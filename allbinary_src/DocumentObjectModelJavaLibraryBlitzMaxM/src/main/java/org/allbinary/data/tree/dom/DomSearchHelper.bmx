' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses Node NodeList Exception BasicArrayList BasicArrayListD

Type DomSearchHelper Extends JObject
    

    Method jinit_DomSearchHelper:DomSearchHelper()
        Return Self
    End Method
End Type

Type DomSearchHelper_S
    Global jinst:DomSearchHelper_S

    Function jc:DomSearchHelper_S()
        If jinst = Null Then
            jinst = New DomSearchHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getNodeNoThrow:Node(nodeName:String, nodeList_l:NodeList)
        Local numberOfNodes:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfNodes
            Local node_l:Node = nodeList_l.item(index)
            If node_l.getNodeName().compareTo(nodeName) = 0 Then
                Return node_l
            End If
                index :+ 1
            Wend
        End If
        Return Null
    End Function
    

    Function getNode:Node(nodeName:String, nodeList_l:NodeList)
        Local node_l:Node = DomSearchHelper_S.getNodeNoThrow(nodeName, nodeList_l)
        If node_l <> Null Then
            Return node_l
        Else
            Throw New Exception.jinit_Exception(nodeName + " Node Not Found in search")
        End If
        Return Null
    End Function
    

    Function getChildNodeList:NodeList(nodeName:String, nodeList_l:NodeList)
        Local node_l:Node = DomSearchHelper_S.getNode(nodeName, nodeList_l)
        Return node_l.getChildNodes()
    End Function
    

    Function getAllNodes:BasicArrayList(nodeName:String, nodeList_l:NodeList)
        Local vector:BasicArrayList = DomSearchHelper_S.getAllNodesNoThrow(nodeName, nodeList_l)
        If vector = Null Then
            Throw New Exception.jinit_Exception(nodeName + " Node Not Found in search")
        Else
            Return vector
        End If
        Return Null
    End Function
    

    Function getAllNodesNoThrow:BasicArrayList(nodeName:String, nodeList_l:NodeList)
        Local nodeVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local numberOfNodes:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < numberOfNodes
            Local node_l:Node = nodeList_l.item(index)
            If node_l.getNodeName().compareTo(nodeName) = 0 Then
                nodeVector.add(node_l)
            End If
                index :+ 1
            Wend
        End If
        Return nodeVector
    End Function
End Type

