Class {
	#name : #RustWindowingBaseEvent,
	#superclass : #Object,
	#classInstVars : [
		'EventTypeMap'
	],
	#category : #'Winit-Events'
}

{ #category : #accessing }
RustWindowingBaseEvent class >> eventMap [
	EventTypeMap ifNil: [ self initializeEventTypeMap ].
	^ EventTypeMap
]

{ #category : #initialization }
RustWindowingBaseEvent class >> initialize [
	EventTypeMap := nil
]

{ #category : #initialization }
RustWindowingBaseEvent class >> initializeEventTypeMap [
	<script: 'self initializeEventTypeMap'>

	| map |
	map := Dictionary new.
	GlutinMappedEvent allSubclassesDo: [ :cls |
		| eventType |
		eventType := cls eventType.
		eventType ifNotNil: [ map at: eventType put: cls ] ].
	EventTypeMap := map
]
