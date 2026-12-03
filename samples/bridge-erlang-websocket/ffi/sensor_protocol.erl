-module(sensor_protocol).
-export([handle_text/1]).

handle_text(<<"temperature">>) ->
    [<<"temperature: 21.5 C">>];
handle_text(_) ->
    [<<"error: unknown command">>].
