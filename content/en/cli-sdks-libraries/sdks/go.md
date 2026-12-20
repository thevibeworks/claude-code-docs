---
title: Go SDK
url: https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go
description: Install and configure the Anthropic Go SDK with context-based cancellation and functional options
---

The Anthropic Go library provides convenient access to the Claude API from applications written in Go.

<Info>
  This page covers what’s specific to the Go SDK. To use Claude’s features, such as tools and structured outputs, see the guides in the [Features overview](https://platform.claude.com/docs/en/build-with-claude/overview). For every API method and parameter, see the [Go API Reference](https://platform.claude.com/docs/en/api/go).
</Info>

## Installation

```go
import (
	"github.com/anthropics/anthropic-sdk-go/v2" // imported as anthropic
)
```

Install with `go get`:

```bash
go get github.com/anthropics/anthropic-sdk-go/v2
```

## Requirements

This library requires Go 1.25+.

## Usage

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"), // defaults to os.LookupEnv("ANTHROPIC_API_KEY")
	)
	message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.MessageParam{
			anthropic.NewUserMessage(anthropic.NewTextBlock("What is a quaternion?")),
		},
		Model: anthropic.ModelClaudeOpus5_5,
	})
	if err != nil {
		panic(err.Error())
	}
	for _, block := range message.Content {
		if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
			fmt.Println(textBlock.Text)
		}
	}
}
```

For authentication options, including Workload Identity Federation, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication). If your API key is a [personal or service account key](https://platform.claude.com/docs/en/manage-claude/api-keys#key-types) scoped to the organization, set the workspace ID in the `anthropic-workspace-id` request header. For this SDK’s per-request option, see [Select a workspace](https://platform.claude.com/docs/en/manage-claude/api-keys#select-a-workspace) on the Developer API keys page.

<AccordionGroup>
  <Accordion title="Conversations">
    ```go
    messages := []anthropic.MessageParam{
    	anthropic.NewUserMessage(anthropic.NewTextBlock("What is my first name?")),
    }

    message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    	Model:     anthropic.ModelClaudeOpus5_5,
    	Messages:  messages,
    	MaxTokens: 1024,
    })
    if err != nil {
    	panic(err)
    }

    fmt.Printf("%+v\n", message.Content)

    messages = append(messages, message.ToParam())
    messages = append(messages, anthropic.NewUserMessage(
    	anthropic.NewTextBlock("My full name is John Doe"),
    ))

    message, err = client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    	Model:     anthropic.ModelClaudeOpus5_5,
    	Messages:  messages,
    	MaxTokens: 1024,
    })
    if err != nil {
    	panic(err)
    }

    fmt.Printf("%+v\n", message.Content)
    ```
  </Accordion>

  <Accordion title="System prompts">
    ```go
    message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    	Model:     anthropic.ModelClaudeOpus5_5,
    	MaxTokens: 1024,
    	System: []anthropic.TextBlockParam{
    		{Text: "Be very serious at all times."},
    	},
    	Messages: messages,
    })
    if err != nil {
    	panic(err)
    }
    fmt.Printf("%+v\n", message.Content)
    ```
  </Accordion>

  <Accordion title="Streaming">
    ```go
    content := "What is a quaternion?"

    stream := client.Messages.NewStreaming(context.TODO(), anthropic.MessageNewParams{
    	Model:     anthropic.ModelClaudeOpus5_5,
    	MaxTokens: 1024,
    	Messages: []anthropic.MessageParam{
    		anthropic.NewUserMessage(anthropic.NewTextBlock(content)),
    	},
    })

    message := anthropic.Message{}
    for stream.Next() {
    	event := stream.Current()
    	err := message.Accumulate(event)
    	if err != nil {
    		panic(err)
    	}

    	switch eventVariant := event.AsAny().(type) {
    	case anthropic.ContentBlockDeltaEvent:
    		switch deltaVariant := eventVariant.Delta.AsAny().(type) {
    		case anthropic.TextDelta:
    			print(deltaVariant.Text)
    		}

    	}
    }

    if stream.Err() != nil {
    	panic(stream.Err())
    }
    ```
  </Accordion>

  <Accordion title="Tool calling">
    ```go
    package main

    import (
    	"context"
    	"encoding/json"
    	"fmt"

    	"github.com/anthropics/anthropic-sdk-go/v2"
    	"github.com/invopop/jsonschema"
    )

    func main() {
    	client := anthropic.NewClient()

    	content := "Where is San Francisco?"

    	println("[user]: " + content)

    	messages := []anthropic.MessageParam{
    		anthropic.NewUserMessage(anthropic.NewTextBlock(content)),
    	}

    	toolParams := []anthropic.ToolParam{
    		{
    			Name:        "get_coordinates",
    			Description: anthropic.String("Accepts a place as an address, then returns the latitude and longitude coordinates."),
    			InputSchema: GetCoordinatesInputSchema,
    		},
    	}
    	tools := make([]anthropic.ToolUnionParam, len(toolParams))
    	for i, toolParam := range toolParams {
    		tools[i] = anthropic.ToolUnionParam{OfTool: &toolParam}
    	}

    	for {
    		message, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
    			Model:     anthropic.ModelClaudeOpus5_5,
    			MaxTokens: 1024,
    			Messages:  messages,
    			Tools:     tools,
    		})

    		if err != nil {
    			panic(err)
    		}

    		print(color("[assistant]: "))
    		for _, block := range message.Content {
    			switch block := block.AsAny().(type) {
    			case anthropic.TextBlock:
    				println(block.Text)
    				println()
    			case anthropic.ToolUseBlock:
    				inputJSON, _ := json.Marshal(block.Input)
    				println(block.Name + ": " + string(inputJSON))
    				println()
    			}
    		}

    		messages = append(messages, message.ToParam())
    		toolResults := []anthropic.ContentBlockParamUnion{}

    		for _, block := range message.Content {
    			switch variant := block.AsAny().(type) {
    			case anthropic.ToolUseBlock:
    				print(color("[user (" + block.Name + ")]: "))

    				var response interface{}
    				switch block.Name {
    				case "get_coordinates":
    					var input struct {
    						Location string `json:"location"`
    					}

    					err := json.Unmarshal([]byte(variant.JSON.Input.Raw()), &input)
    					if err != nil {
    						panic(err)
    					}

    					response = GetCoordinates(input.Location)
    				}

    				b, err := json.Marshal(response)
    				if err != nil {
    					panic(err)
    				}

    				println(string(b))

    				toolResults = append(toolResults, anthropic.NewToolResultBlock(block.ID, string(b), false))
    			}

    		}
    		if len(toolResults) == 0 {
    			break
    		}
    		messages = append(messages, anthropic.NewUserMessage(toolResults...))
    	}
    }

    type GetCoordinatesInput struct {
    	Location string `json:"location" jsonschema_description:"The location to look up."`
    }

    var GetCoordinatesInputSchema = GenerateSchema[GetCoordinatesInput]()

    type GetCoordinateResponse struct {
    	Long float64 `json:"long"`
    	Lat  float64 `json:"lat"`
    }

    func GetCoordinates(location string) GetCoordinateResponse {
    	return GetCoordinateResponse{
    		Long: -122.4194,
    		Lat:  37.7749,
    	}
    }

    func GenerateSchema[T any]() anthropic.ToolInputSchemaParam {
    	reflector := jsonschema.Reflector{
    		AllowAdditionalProperties: false,
    		DoNotReference:            true,
    	}
    	var v T

    	schema := reflector.Reflect(v)

    	return anthropic.ToolInputSchemaParam{
    		Properties: schema.Properties,
    		Required:   schema.Required,
    	}
    }

    func color(s string) string {
    	return fmt.Sprintf("\033[1;%sm%s\033[0m", "33", s)
    }
    ```
  </Accordion>
</AccordionGroup>

## Request fields

The Anthropic library uses the [`omitzero`](https://tip.golang.org/doc/go1.24#encodingjsonpkgencodingjson) semantics from the Go 1.24+ `encoding/json` release for request fields.

Whether the SDK sends a zero value in the body or query depends on the field:

| Field | Struct tag | Zero value |
| ----- | ----- | ----- |
| Required primitive, such as `int64` or `string`, or required `time.Time` | `api:"required"` without `omitzero` | Sent |
| `param.Opt[T]`, the type of most optional primitives | `omitzero` | Sent only if you set it, as in `anthropic.Int(0)` |
| Map, slice, string enum (such as `Model`), or struct other than `time.Time` | `omitzero` | Left out, even when required |

The SDK doesn’t check that you set required body or query fields, so it sends an unset `MaxTokens` as `0`. The API can accept that value and [return no output](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache). To set a `param.Opt[T]` field, use a constructor, such as `anthropic.String(string)` or `anthropic.Int(int64)`.

The `param.IsOmitted(any)` function can confirm the presence of any `omitzero` field.

```go
p := anthropic.ExampleParams{
	ID:   "id_xxx",                // required property
	Name: anthropic.String("..."), // optional property

	Point: anthropic.Point{
		X: 0,                // required field will serialize as 0
		Y: anthropic.Int(1), // optional field will serialize as 1
		// ... omitted non-required fields will not be serialized
	},

	Origin: anthropic.Origin{}, // the zero value of [Origin] is considered omitted
}
```

To send `null` instead of a `param.Opt[T]`, use `param.Null[T]()`. To send `null` instead of a struct `T`, use `param.NullStruct[T]()`.

```go
p.Name = param.Null[string]()       // 'null' instead of string
p.Point = param.NullStruct[Point]() // 'null' instead of struct

param.IsNull(p.Name)  // true
param.IsNull(p.Point) // true
```

Request structs contain a `.SetExtraFields(map[string]any)` method that can send non-conforming fields in the request body. Extra fields overwrite any struct fields with a matching key.

<Warning>
  For security reasons, only use `SetExtraFields` with trusted data.
</Warning>

To send a custom value instead of a struct, use the generic function `param.Override` (for example, `param.Override[anthropic.FooParams](12)`).

```go
// In cases where the API specifies a given type,
// but you want to send something else, use [SetExtraFields]:
p.SetExtraFields(map[string]any{
	"x": 0.01, // send "x" as a float instead of int
})

// Send a number instead of an object
custom := param.Override[anthropic.FooParams](12)
```

### Request unions

Unions are represented as a struct with fields prefixed by “Of” for each of its variants. Only one field can be non-zero. The non-zero field is serialized.

Subproperties of the union can be accessed through methods on the union struct. These methods return a pointer to the value, if present.

```go
// Only one field can be non-zero, use param.IsOmitted() to check if a field is set
type AnimalUnionParam struct {
	OfCat *Cat `json:",omitzero,inline"`
	OfDog *Dog `json:",omitzero,inline"`
}

animal := AnimalUnionParam{
	OfCat: &Cat{
		Name: "Whiskers",
		Owner: PersonParam{
			Address: AddressParam{Street: "3333 Coyote Hill Rd", ZipCode: 0},
		},
	},
}

// Mutating a field
if address := animal.GetOwner().GetAddress(); address != nil {
	address.ZipCode = 94304
}
```

### Deserializing parameters

<Note>
  `param.SetJSON` requires SDK v1.20.0 or later.
</Note>

Parameter types (types with `Param` in their names, such as `MessageNewParams` or `ToolUnionParam`) are designed for outgoing requests only. They marshal correctly to JSON but do not fully support round-trip deserialization. If you unmarshal JSON into a parameter struct and marshal it again, the SDK can lose values without an error. These include keys that the struct doesn’t define, unknown variants of most unions, and explicit nulls on fields that aren’t a `param.Opt[T]`.

To rebuild parameters from raw JSON (for example, from a database, middleware, or a previous request) without that loss, make two calls:

1. Call `UnmarshalJSON` to fill the struct’s fields so that your code can read them.
2. Call `param.SetJSON` to attach the raw JSON. For `MessageNewParams`, the SDK then sends that JSON in place of the struct’s body fields, even if you change one.

```go
import (
	// ...
	"github.com/anthropics/anthropic-sdk-go/v2/packages/param"
)

func main() {
	original := anthropic.MessageNewParams{
		Model:     anthropic.ModelClaudeOpus5_5,
		MaxTokens: 1024,
		Messages: []anthropic.MessageParam{
			anthropic.NewUserMessage(anthropic.NewTextBlock("hello")),
		},
		Tools: []anthropic.ToolUnionParam{{
			OfBashTool20250124: &anthropic.ToolBash20250124Param{
				Type: "bash_20250124",
				Name: "bash",
			},
		}},
	}
	// Serialize params (for example, for storage or forwarding)
	b, err := json.Marshal(original)
	if err != nil {
		panic(err)
	}

	// Later, reconstruct params from the stored JSON
	var params anthropic.MessageNewParams
	if err := params.UnmarshalJSON(b); err != nil {
		panic(err)
	}
	param.SetJSON(b, &params)

	// params now marshals to the stored JSON, not to its fields
	b2, _ := json.Marshal(params)
	fmt.Println(string(b) == string(b2)) // true
}
```

For this use case, `param.SetJSON` (available since v1.20.0) is preferred over the more general `param.Override[T](any)` because it doesn’t require spelling out the type parameter and makes the round-trip intent explicit.

To rebuild a value that is itself a union, such as a single `MessageParam` or `ToolUnionParam`, skip step 1. If `UnmarshalJSON` fills a variant, the SDK sends that variant instead of the raw JSON.

## Response objects

All fields in response structs are ordinary value types (not pointers or wrappers). Response structs also include a special `JSON` field containing metadata about each property.

```go
type Animal struct {
	Name   string `json:"name" api:"nullable"`
	Owners int    `json:"owners"`
	Age    int    `json:"age"`
	JSON   struct {
		Name        respjson.Field
		Owners      respjson.Field
		Age         respjson.Field
		ExtraFields map[string]respjson.Field
	} `json:"-"`
}
```

To handle optional data, use the `.Valid()` method on the JSON field. `.Valid()` returns true when the field is present, non-`null`, and was unmarshaled successfully.

If `.Valid()` is false, the corresponding field will be its zero value.

```go
raw := `{"owners": 1, "name": null}`

var res Animal
json.Unmarshal([]byte(raw), &res)

// Accessing regular fields

res.Owners // 1
res.Name   // ""
res.Age    // 0

// Optional field checks

res.JSON.Owners.Valid() // true
res.JSON.Name.Valid()   // false
res.JSON.Age.Valid()    // false

// Raw JSON values

res.JSON.Owners.Raw()                  // "1"
res.JSON.Name.Raw() == "null"          // true
res.JSON.Name.Raw() == respjson.Null   // true
res.JSON.Age.Raw() == ""               // true
res.JSON.Age.Raw() == respjson.Omitted // true
```

These `.JSON` structs also include an `ExtraFields` map containing any properties in the JSON response that were not specified in the struct. This can be useful for API features not yet present in the SDK.

```go
body := res.JSON.ExtraFields["my_unexpected_field"].Raw()
```

### Response unions

In responses, unions are represented by a flattened struct containing all possible fields from each of the object variants. To convert it to a variant, use the `.AsFooVariant()` method or the `.AsAny()` method if present.

If a response value union contains primitive values, primitive fields will be alongside the properties but prefixed with `Of` and feature the tag `json:"...,inline"`.

```go
type AnimalUnion struct {
	// From variants [Dog], [Cat]
	Owner Person `json:"owner"`
	// From variant [Dog]
	DogBreed string `json:"dog_breed"`
	// From variant [Cat]
	CatBreed string `json:"cat_breed"`
	// ...

	JSON struct {
		Owner respjson.Field
		// ...
	} `json:"-"`
}

// If animal variant
if animal.Owner.Address.ZipCode == "" {
	panic("missing zip code")
}

// Switch on the variant
switch variant := animal.AsAny().(type) {
case Dog:
case Cat:
default:
	panic("unexpected type")
}
```

## Error handling

When the API returns a non-success status code, the SDK returns an error with type `*anthropic.Error`. This contains the `StatusCode`, `*http.Request`, and `*http.Response` values of the request, along with the JSON of the error body (much like other response objects in the SDK). The error also includes the `RequestID` from the response headers, which is useful for troubleshooting with Anthropic support.

To handle errors, use the `errors.As` pattern:

```go
_, err := client.Messages.New(context.TODO(), anthropic.MessageNewParams{
	MaxTokens: 1024,
	Messages: []anthropic.MessageParam{
		anthropic.NewUserMessage(anthropic.NewTextBlock("What is a quaternion?")),
	},
	Model: anthropic.ModelClaudeOpus5_5,
})
if err != nil {
	var apierr *anthropic.Error
	if errors.As(err, &apierr) {
		println("Request ID:", apierr.RequestID)
		println(string(apierr.DumpRequest(true)))  // Prints the serialized HTTP request
		println(string(apierr.DumpResponse(true))) // Prints the serialized HTTP response
	}
	panic(err.Error()) // For an error status, the text includes the status code and any request ID
}
```

To branch on the error code and the HTTP status, see [Handle errors](https://platform.claude.com/docs/en/api/handle-errors).

Errors that don’t come from the API have other types. For example, if the SDK can’t connect, use `errors.As` to find a `*url.Error`, which might wrap a `*net.OpError`.

## Retries

By default, the SDK retries certain errors up to two times (three attempts in all). It retries [some create methods](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go#retries-for-create-methods) in fewer cases.

For most methods, such as `client.Messages.New()`, the SDK retries connection errors, timeouts, 408 Request Timeout, 409 Conflict, 429 Too Many Requests, and 5xx server errors.

For these methods, if a response has an `x-should-retry` header (`true` or `false`), the SDK follows it instead of the status. Between attempts, the SDK waits as long as the `retry-after` header says, or it uses a short exponential backoff.

Use `option.WithMaxRetries()` to configure or disable retries:

```go
// Configure the default for all requests:
client := anthropic.NewClient(
	option.WithMaxRetries(0), // default is 2
)

// Override per-request:
// ...
	client.Messages.New(
		context.TODO(),
		anthropic.MessageNewParams{
			MaxTokens: 1024,
			Messages: []anthropic.MessageParam{
				anthropic.NewUserMessage(anthropic.NewTextBlock("What is a quaternion?")),
			},
			Model: anthropic.ModelClaudeOpus5_5,
		},
		option.WithMaxRetries(5),
	)
```

### Retries for create methods

To avoid duplicate resources, the SDK retries some create methods, such as `client.Beta.Agents.New()`, in only two cases:

* The API returns a 429 Too Many Requests response.
* The SDK can’t connect to the API, so it never sends the request.

In both cases, the API hasn’t processed the request, so a retry can’t create a second resource.

These methods return any other error without a retry even if the response has `x-should-retry: true`. The API might have created the resource if a server error occurred or if the connection dropped or timed out after the SDK sent the request. Check whether the resource exists before you call the method again.

## Timeouts

By default, these limits apply to each attempt at a request:

* **Non-streaming Messages requests:** The attempt times out after 10 minutes.
* **All requests to the Claude API:** The default HTTP client waits at most 10 minutes for the response headers.

Neither limit caps the total length of a stream. To limit a whole call, pass a context that has a timeout.

Note that if a request is [retried](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go#retries), the context timeout does not start over. To set a per-retry timeout, use `option.WithRequestTimeout()`.

```go
// This sets the timeout for the request, including all the retries.
ctx, cancel := context.WithTimeout(context.Background(), 5*time.Minute)
defer cancel()
// ...
	client.Messages.New(
		ctx,
		anthropic.MessageNewParams{
			MaxTokens: 1024,
			Messages: []anthropic.MessageParam{
				anthropic.NewUserMessage(anthropic.NewTextBlock("What is a quaternion?")),
			},
			Model: anthropic.ModelClaudeOpus5_5,
		},
		// This sets the per-retry timeout
		option.WithRequestTimeout(20*time.Second),
	)
```

By default, a stream that has started fails after 5 minutes with no data. To change that limit, pass `option.WithStreamIdleTimeout()` to the client or the request (`0` for no limit).

## Long requests

<Warning>
  Consider using the streaming Messages API for longer-running requests.
</Warning>

Avoid setting a large `MaxTokens` value without using streaming as some networks might drop idle connections after a certain period of time, which can cause the request to fail or [time out](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go#timeouts) without receiving a response from Anthropic.

The SDK uses `MaxTokens` to estimate how long a non-streaming Messages request could take. If the estimate is over 10 minutes, the SDK doesn’t send the request. It returns the error `streaming is required for operations that may take longer than 10 minutes`. To avoid the error, do either of the following:

* **Stream the response (recommended):** Call `client.Messages.NewStreaming()`.
* **Set a request timeout:** Pass [`option.WithRequestTimeout()`](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go#timeouts) directly to the client or the request. Any non-zero value prevents the error, so choose one that’s long enough for the response. A timeout on the context doesn’t prevent it. An idle connection can still drop.

If you set a timeout, the default HTTP client still waits at most 10 minutes for the response headers. To wait longer, also pass your own client, such as `&http.Client{}`, with `option.WithHTTPClient()`.

## File uploads

Request parameters that correspond to file uploads in multipart requests are typed as `io.Reader`. The SDK sends the reader’s contents as a multipart form part with these values:

* **File name:** Empty, unless the reader has a `Filename()` or `Name()` method. A file that `os.Open()` returns has `Name()`, and the SDK sends the part of its path after the last `/`.
* **Content type:** `application/octet-stream`, unless the reader has a `ContentType()` method.

To set both yourself, wrap the reader with the `anthropic.File()` helper, which takes the reader, a file name, and a content type:

```go
// A file from the filesystem
file, err := os.Open("/path/to/file.json")
if err != nil {
	panic(err)
}
defer file.Close()
fileMetadata, err := client.Files.Upload(context.TODO(), anthropic.FileUploadParams{
	File: anthropic.File(file, "custom-name.json", "application/json"),
})
if err != nil {
	panic(err)
}
fmt.Println(fileMetadata.ID)

// A file from a string
fileMetadata, err = client.Files.Upload(context.TODO(), anthropic.FileUploadParams{
	File: anthropic.File(strings.NewReader("my file contents"), "custom-name.json", "application/json"),
})
if err != nil {
	panic(err)
}
fmt.Println(fileMetadata.ID)
```

## Pagination

This library provides some conveniences for working with paginated list endpoints.

You can use `.ListAutoPaging()` methods to iterate through items across all pages:

```go
iter := client.Messages.Batches.ListAutoPaging(context.TODO(), anthropic.MessageBatchListParams{
	Limit: anthropic.Int(20),
})
// Automatically fetches more pages as needed.
for iter.Next() {
	messageBatch := iter.Current()
	fmt.Println(messageBatch.ID)
}
if err := iter.Err(); err != nil {
	panic(err.Error())
}
```

Or you can use simple `.List()` methods to fetch a single page and receive a standard response object with additional helper methods such as `.GetNextPage()`:

```go
page, err := client.Messages.Batches.List(context.TODO(), anthropic.MessageBatchListParams{
	Limit: anthropic.Int(20),
})
for page != nil {
	for _, batch := range page.Data {
		fmt.Println(batch.ID)
	}
	page, err = page.GetNextPage()
}
if err != nil {
	panic(err.Error())
}
```

## RequestOptions

This library uses the functional options pattern. Functions defined in the `option` package return a `RequestOption`, which is a closure that mutates a `RequestConfig`. These options can be supplied to the client or at individual requests. For example:

```go
client := anthropic.NewClient(
	// Adds a header to every request made by the client
	option.WithHeader("X-Some-Header", "custom_header_info"),
)

client.Messages.New(context.TODO(), // ...,
	// Override the header
	option.WithHeader("X-Some-Header", "some_other_custom_header_info"),
	// Add an undocumented field to the request body, using sjson syntax
	option.WithJSONSet("some.json.path", map[string]string{"my": "object"}),
)
```

The request option `option.WithDebugLog(nil)` might be helpful while debugging.

See the [full list of request options](https://pkg.go.dev/github.com/anthropics/anthropic-sdk-go/v2/option).

## HTTP client customization

For request middleware (`option.WithMiddleware`) and replacing the default `http.Client` (`option.WithHTTPClient`), see [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware).

## Platform integrations

<Note>
  For detailed platform setup guides with code examples, see:

  * [Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock)
  * [Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy)
  * [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws)
  * [Claude Models on Google Cloud (Google managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed)
  * [Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry)

  See also [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed).
</Note>

The Go SDK supports the following platforms:

* **Claude Models on Google Cloud (Google managed):** `import "github.com/anthropics/anthropic-sdk-go/v2/vertex"`. Use `vertex.WithGoogleAuth(ctx, region, projectID)` or `vertex.WithCredentials(ctx, region, projectID, creds)`.

* **Bedrock:** `import "github.com/anthropics/anthropic-sdk-go/v2/bedrock"`. What you use depends on the endpoint:

  * **`bedrock-mantle`:** `bedrock.NewMantleClient`. It streams over SSE.
  * **`bedrock-runtime`:** `bedrock.WithLoadDefaultConfig(ctx)` or `bedrock.WithConfig(cfg)`, for the `InvokeModel` API.

* **Claude Platform on AWS:** `import anthropicaws "github.com/anthropics/anthropic-sdk-go/v2/aws"`. Use `anthropicaws.NewClient(ctx, cfg)` with an `anthropicaws.ClientConfig` value to construct a client; set `WorkspaceID` on the config or the `ANTHROPIC_AWS_WORKSPACE_ID` environment variable. The `anthropicaws` import alias avoids a name collision with `github.com/aws/aws-sdk-go-v2/aws` when both are imported. Available in beta.

* **Foundry:** `import "github.com/anthropics/anthropic-sdk-go/v2/foundry"`. Use `foundry.NewClient(cfg)` with a `foundry.ClientConfig` value to construct a client; set `APIKey` (or `AzureADTokenProvider` for Microsoft Entra ID) and `Resource` on the config, or the `ANTHROPIC_FOUNDRY_API_KEY` and `ANTHROPIC_FOUNDRY_RESOURCE` environment variables.

The Go SDK also supports Claude Models on Google Cloud (Anthropic managed) through the `github.com/anthropics/anthropic-sdk-go/v2/googlecloud` package. To construct a client, call `googlecloud.NewClient(ctx, cfg)` with a `googlecloud.ClientConfig` value. This client is in beta. Set `WorkspaceID` on the config or set the `ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID` environment variable. See [Project, location, and workspace resolution](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#project-location-and-workspace-resolution) for how the client resolves the workspace ID.

## Advanced usage

### Accessing raw response data (for example, response headers)

You can access the raw HTTP response data by using the `option.WithResponseInto()` request option. This is useful when you need to examine response headers, status codes, or other details.

```go
// Create a variable to store the HTTP response
var response *http.Response
message, err := client.Messages.New(
	context.TODO(),
	anthropic.MessageNewParams{
		MaxTokens: 1024,
		Messages: []anthropic.MessageParam{
			anthropic.NewUserMessage(anthropic.NewTextBlock("What is a quaternion?")),
		},
		Model: anthropic.ModelClaudeOpus5_5,
	},
	option.WithResponseInto(&response),
)
if err != nil {
	// handle error
}
fmt.Printf("%+v\n", message.Content)

fmt.Printf("Status Code: %d\n", response.StatusCode)
fmt.Printf("Headers: %+#v\n", response.Header)
```

### OpenTelemetry tracing

When your application registers an OpenTelemetry tracer provider, the SDK emits a span for each request that it sends. To send the spans to your observability platform, see [Set up OpenTelemetry with the Anthropic SDK](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk).

### Making custom/undocumented requests

This library is typed for convenient access to the documented API. If you need to access undocumented endpoints, parameters, or response properties, the library can still be used.

#### Undocumented endpoints

To make requests to undocumented endpoints, you can use `client.Get`, `client.Post`, and other HTTP verbs. `RequestOptions` on the client, such as retries, are respected when making these requests.

```go
var (
	// params can be an io.Reader, a []byte, an encoding/json serializable object,
	// or a "...Params" struct defined in this library.
	params map[string]any

	// result can be an []byte, *http.Response, a encoding/json deserializable object,
	// or a model defined in this library.
	result *http.Response
)
err := client.Post(context.Background(), "/unspecified", params, &result)
if err != nil {
	// ...
}
```

#### Undocumented request parameters

To send an undocumented parameter, use `option.WithQuery()` for the query string or `option.WithJSONSet()` for a JSON body. For the body, you can also call `SetExtraFields` on the params struct (see [Request fields](https://platform.claude.com/docs/en/cli-sdks-libraries/sdks/go#request-fields)). This example, which uses made-up `Foo` types, sets a nested body field with an [sjson path](https://github.com/tidwall/sjson):

```go
params := FooNewParams{
	ID: "id_xxxx",
	Data: FooNewParamsData{
		FirstName: anthropic.String("John"),
	},
}
client.Foo.New(context.Background(), params, option.WithJSONSet("data.last_name", "Doe"))
```

#### Undocumented response properties

To access undocumented response properties, read the raw JSON as a string. In these calls, `message` is a response struct, such as the result of `client.Messages.New()`:

* **A property that the struct doesn’t define:** Call `message.JSON.ExtraFields["my_field"].Raw()`. `ExtraFields` is a `map[string]respjson.Field`.
* **A property that the struct defines:** Call `Raw()` on its `JSON` entry, as in `message.JSON.ID.Raw()`.
* **The whole response:** Call `message.RawJSON()`.

## Semantic versioning

This package generally follows [SemVer](https://semver.org/spec/v2.0.0.html) conventions, though certain backward-incompatible changes may be released as minor versions:

1. Changes to library internals that are technically public but not intended or documented for external use.
2. Changes that aren’t expected to impact the vast majority of users in practice.

Backward compatibility is taken seriously to ensure you can rely on a smooth upgrade experience.

Every request to the Claude API uses an API version. With this SDK, your requests use the API version that was current when your SDK’s major version was released, so you move to a new API version by upgrading to a new major version. Version 2.0.0 is the first to use `2026-10-21`. Its module path is `github.com/anthropics/anthropic-sdk-go/v2`. See [Migrating to API version 2026-10-21](https://platform.claude.com/docs/en/api/migration-2026-10-21#upgrade) for how to upgrade.

Your feedback is welcome; open an [issue](https://github.com/anthropics/anthropic-sdk-go/issues) with questions, bugs, or suggestions.

## Additional resources

* [GitHub repository](https://github.com/anthropics/anthropic-sdk-go)
* [Go package documentation](https://pkg.go.dev/github.com/anthropics/anthropic-sdk-go/v2)
* [Go API Reference](https://platform.claude.com/docs/en/api/go)
* [Streaming Messages](https://platform.claude.com/docs/en/build-with-claude/streaming)
