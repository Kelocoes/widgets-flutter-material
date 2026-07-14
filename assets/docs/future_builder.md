# FutureBuilder

A widget that builds itself based on the latest snapshot of interaction with a `Future`, simplifying how asynchronous data fetches are rendered in the user interface.

## Description

The `FutureBuilder` is a standard helper class for rendering the lifecycle of an asynchronous task. It listens to a given `Future` and triggers build rebuilds when the state transitions from inactive, to waiting, and finally to done (carrying either data or an error). This allows developers to display loaders, show errors, or show contents with very little boilerplate.

## Key Properties

- **future**: The asynchronous computation to which this builder is currently connected.
- **initialData**: Optional data that is used to populate the snapshot before the future completes, preventing blank states.
- **builder**: A function that receives the BuildContext and the current state snapshot (`AsyncSnapshot`), returning the widget subtree that matches the state.
