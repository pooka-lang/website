---
title = "Keep sensor state over WebSockets"
shelf = "web"
level = "Intermediate"
order = 2
uses = ["whiplash", "actors", "classes", "pattern matching"]
card = "Share a simulated thermometer between WebSocket clients with a Pooka actor."
summary = "Build a small temperature monitor. A Pooka actor holds the latest reading and serves it to every connected client."
ingredients = ["`whiplash` for the WebSocket listener", "An `actor` for shared state", "A `class` for an immutable reading", "`match` and `?` for command parsing"]
sample_name = "websocket-sensors"
files = ["src/main.pooka", "test/sensors.spec.pooka"]
layout = "recipe"
permalink = "/cookbook/websocket-sensors/"
---

## Set up the project

```sh
pooka new websocket_sensors
cd websocket_sensors
pooka add whiplash
pooka add pooka_http
pooka add pooka_otp
```

Replace `src/main.pooka` with the program above. Add the test to
`test/sensors.spec.pooka` and run `pooka test`.

## Read a temperature

Run `pooka run`, open `http://127.0.0.1:8080/`, and paste this into the
browser console:

```javascript
const sensor = new WebSocket("ws://127.0.0.1:8080/sensors");
sensor.onmessage = ({ data }) => console.log(data);
sensor.onopen = () => {
  sensor.send("read");
  sensor.send("sample 24");
  sensor.send("sample 90");
  sensor.send("read");
};
```

```text
21 C | samples: 0
24 C | samples: 1
error: temperature must be a whole number from -40 to 85
24 C | samples: 1
```

Open another tab and send `read` to see the same reading. The actor is created
once, before the listener starts. Each WebSocket callback closes over that
same actor.

## Follow a message

The parser matches the shape of the command. The `?` operator returns a
validation error before a rejected sample can reach the actor. A valid sample
sends an asynchronous `be` message. The following `reading()` call from the
same handler comes after it in the actor's mailbox. It returns an immutable
`Reading` with the latest temperature and sample count.

All tabs share the reading, and another client's sample can arrive between
the update and the read. The example uses simulated input on a local listener,
so you can try the state changes without connecting any equipment.

[Whiplash WebSocket guide](https://github.com/whiplash-server/whiplash/blob/main/docs/websockets.md)

If you already have Erlang message logic, see [Bridge a WebSocket to Erlang](/cookbook/bridge-erlang-websocket/).
