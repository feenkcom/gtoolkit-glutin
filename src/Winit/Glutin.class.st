Class {
	#name : #Glutin,
	#superclass : #Object,
	#classVars : [
		'AccessMutex'
	],
	#category : #'Winit-Library'
}

{ #category : #'class initialization' }
Glutin class >> critical: aBlock [
	^ AccessMutex critical: aBlock
]

{ #category : #'class initialization' }
Glutin class >> initialize [
	AccessMutex := Mutex new
]

{ #category : #testing }
Glutin class >> isInteractive [
	^ Smalltalk session isInteractive
]

{ #category : #testing }
Glutin class >> isSupported [
	^ self isInteractive
		and: [ GlutinLibrary uniqueInstance hasModule ]
]
