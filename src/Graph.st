Object subclass: #Graph
    instanceVariableNames: 'adjacencyList'
    classVariableNames: ''
    package: 'GraphBasics'

initialize
    adjacencyList := Dictionary new.

addNode: aNode
    adjacencyList at: aNode ifAbsentPut: [ OrderedCollection new ].

addEdge: node1 to: node2
    self addNode: node1.
    self addNode: node2.
    
    (adjacencyList at: node1) add: node2.
    (adjacencyList at: node2) add: node1.

bfsFrom: startNode
    | visited queue result |
    
    visited := Set new.
    queue := OrderedCollection new.
    result := OrderedCollection new.
    
    queue add: startNode.
    visited add: startNode.
    
    [ queue isEmpty ] whileFalse: [
        | current |
        current := queue removeFirst.
        result add: current.
        
        (adjacencyList at: current ifAbsent: [ #() ]) do: [ :neighbor |
            (visited includes: neighbor) ifFalse: [
                visited add: neighbor.
                queue add: neighbor.
            ].
        ].
    ].
    
    ^ result

dfsFrom: startNode
    | visited stack result |
    
    visited := Set new.
    stack := OrderedCollection new.
    result := OrderedCollection new.
    
    stack add: startNode.
    
    [ stack isEmpty ] whileFalse: [
        | current |
        current := stack removeLast.
        
        (visited includes: current) ifFalse: [
            visited add: current.
            result add: current.
            
            (adjacencyList at: current ifAbsent: [ #() ]) do: [ :neighbor |
                (visited includes: neighbor) ifFalse: [
                    stack add: neighbor.
                ].
            ].
        ].
    ].
    
    ^ result