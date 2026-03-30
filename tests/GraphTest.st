TestCase subclass: #GraphTest
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'GraphBasics-Tests'

testBFS
    | graph result |
    
    graph := Graph new.
    
    graph addEdge: 1 to: 2.
    graph addEdge: 1 to: 3.
    graph addEdge: 2 to: 4.
    
    result := graph bfsFrom: 1.
    
    self assert: result equals: #(1 2 3 4) asOrderedCollection.

testDFS
    | graph result |
    
    graph := Graph new.
    
    graph addEdge: 1 to: 2.
    graph addEdge: 1 to: 3.
    graph addEdge: 2 to: 4.
    
    result := graph dfsFrom: 1.
    
    self assert: (result includesAll: #(1 2 3 4)).