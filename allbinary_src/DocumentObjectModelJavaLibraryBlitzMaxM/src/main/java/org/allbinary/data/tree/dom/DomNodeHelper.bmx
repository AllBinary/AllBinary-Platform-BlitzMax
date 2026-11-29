' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses Node NodeList StringUtil DomSearchHelper Exception StringMaker

Type DomNodeHelper Extends JObject
    

    Method jinit_DomNodeHelper:DomNodeHelper()
        Return Self
    End Method
End Type

Type DomNodeHelper_S
    Global jinst:DomNodeHelper_S

    Function jc:DomNodeHelper_S()
        If jinst = Null Then
            jinst = New DomNodeHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getFirstChildElement:Node(parentNode:Node)
        Local node_l:Node = parentNode.getFirstChild()
        If (node_l <> Null) And (node_l.getNodeType() <> Node_S.jc().ELEMENT_NODE) Then
            Local nodeList_l:NodeList = parentNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                node_l = nodeList_l.item(index)
                If node_l.getNodeType() = 1 Then
                    Exit jl1
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return node_l
    End Function
    

    Function getTextNodeValue:String(node_l:Node)
        Local nodeTextNode:Node = node_l.getFirstChild()
        If nodeTextNode <> Null Then
            Return nodeTextNode.getNodeValue()
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
    End Function
    

    Function getTextNodeValue:String(nodeName:String, nodeList_l:NodeList)
        Local node_l:Node = DomSearchHelper_S.getNode(nodeName, nodeList_l)
        Return DomNodeHelper_S.getTextNodeValue(node_l)
    End Function
    

    Function getTextNodesValue:String(node_l:Node)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < nodeList_l.getLength()
            Local nodeTextNode:Node = nodeList_l.item(index)
            If nodeTextNode.getNodeType() = Node_S.jc().TEXT_NODE Then
                If nodeTextNode <> Null Then
                    stringBuffer.append(nodeTextNode.getNodeValue())
                End If
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

