Class {
	#name : #Winit30,
	#superclass : #Object,
	#traits : 'TWinit30',
	#classTraits : 'TWinit30 classTrait',
	#classVars : [
		'IsSupportedCache'
	],
	#category : #'Winit-Library'
}

{ #category : #testing }
Winit30 class >> isInteractive [
	^ Smalltalk session isInteractive
]

{ #category : #testing }
Winit30 class >> isSupported [
	IsSupportedCache
		ifNil: [ IsSupportedCache := WinitSessionCache
					getter: [ self isInteractive and: [ Winit30Library uniqueInstance hasModule ] ] ].
	^ IsSupportedCache value
]
