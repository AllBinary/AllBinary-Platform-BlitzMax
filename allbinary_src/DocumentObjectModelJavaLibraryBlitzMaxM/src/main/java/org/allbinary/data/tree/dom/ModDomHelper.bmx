' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses Node Document Exception DomData JInteger HashMap StringUtil Set ClassUtil CommonSeps BasicArrayList

Type ModDomHelper Extends JObject
    

    Method jinit_ModDomHelper:ModDomHelper()
        Return Self
    End Method
End Type

Type ModDomHelper_S
    Global jinst:ModDomHelper_S

    Function jc:ModDomHelper_S()
        If jinst = Null Then
            jinst = New ModDomHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createTextNode:Node(document_l:Document, name:String, text:String)
        Local newValueNode:Node = document_l.createElement(name)
        Local newValueTextNode:Node = document_l.createTextNode(text)
        newValueNode.appendChild(newValueTextNode)
        Return newValueNode
    End Function
    

    Function createValueNode:Node(document_l:Document, text:String)
        Return ModDomHelper_S.createTextNode(document_l, DomData_S.jc().VALUE, text)
    End Function
    

    Function createNameNode:Node(document_l:Document, text:String)
        Return ModDomHelper_S.createTextNode(document_l, DomData_S.jc().NAME, text)
    End Function
    

    Function createIndexNode:Node(document_l:Document, index:Int)
        Return ModDomHelper_S.createTextNode(document_l, DomData_S.jc().INDEX, New JInteger.jinit_JInteger(index).toString())
    End Function
    

    Function createNameValueNodes:Node(document_l:Document, elementName:String, nameText:String, valueText:String)
        Local newNode:Node = document_l.createElement(elementName)
        newNode.appendChild(ModDomHelper_S.createNameNode(document_l, nameText))
        newNode.appendChild(ModDomHelper_S.createValueNode(document_l, valueText))
        Return newNode
    End Function
    

    Function createNameValueNodes:Node(document_l:Document, elementNameAndNameText:String, valueText:String)
        Local newNode:Node = ModDomHelper_S.createNameValueNodes(document_l, elementNameAndNameText, elementNameAndNameText, valueText)
        Return newNode
    End Function
    

    Function createNameValueIndexNodes:Node(document_l:Document, elementNameAndNameText:String, index:Int, valueText:String)
        Local newNode:Node = ModDomHelper_S.createNameValueNodes(document_l, elementNameAndNameText, valueText)
        newNode.appendChild(ModDomHelper_S.createIndexNode(document_l, index))
        Return newNode
    End Function
    

    Function createNameValueNodes:Node(document_l:Document, rootNode:String, hashMap_l:HashMap)
        Local node_l:Node = document_l.createElement(rootNode)
        Return ModDomHelper_S.createNameValueNodes(document_l, node_l, hashMap_l)
    End Function
    

    Function createNameValueNodes:Node(document_l:Document, node_l:Node, hashMap_l:HashMap)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local keySet:Set = hashMap_l.keySet()
        Local keyArray:Object[] = keySet.toArray()
        Local size:Int = keyArray.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local objectKey:Object = keyArray[i]
            Local name:String = String(objectKey)
            Local anyType:Object = hashMap_l.get(objectKey)
            If anyType = Null Then
                Local value:String = stringUtil_l.EMPTY_STRING
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
            ElseIf (String(anyType) <> Null) Then
                Local value:String = stringUtil_l.getNonNull(String(anyType))
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
            ElseIf (HashMap(anyType) <> Null) Then
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, hashMap_l))
            Else
                Throw New Exception.jinit_Exception("HashMap value is the wrong instance and is: " + ClassUtil_S.viewAll(anyType, CommonSeps_S.getInstance().NEW_LINE))
            End If
                i :+ 1
            Wend
        End If
        Return node_l
    End Function
    

    Function createNameValueNodes:Node(document_l:Document, rootNodeName:String, duplicateNodeName:String, valueVector:BasicArrayList)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local node_l:Node = document_l.createElement(rootNodeName)
        Local size:Int = valueVector.size()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            Local value:String = stringUtil_l.getNonNull(String(valueVector.get(i)))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, duplicateNodeName, value))
                i :+ 1
            Wend
        End If
        Return node_l
    End Function
    

    Function createNameValueIndexNodes:Node(document_l:Document, rootNodeName:String, duplicateNodeName:String, valueVector:BasicArrayList)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local node_l:Node = document_l.createElement(rootNodeName)
        Local size:Int = valueVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local value:String = stringUtil_l.getNonNull(String(valueVector.get(index)))
            node_l.appendChild(ModDomHelper_S.createNameValueIndexNodes(document_l, duplicateNodeName, index, value))
                index :+ 1
            Wend
        End If
        Return node_l
    End Function
    

    Function createNodeWithValueNodes:Node(document_l:Document, rootNode:String, hashMap_l:HashMap)
        Local node_l:Node = document_l.createElement(rootNode)
        Return ModDomHelper_S.createNodeWithValueNodes(document_l, node_l, hashMap_l)
    End Function
    

    Function createNodeWithValueNodes:Node(document_l:Document, node_l:Node, hashMap_l:HashMap)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local keySet:Set = hashMap_l.keySet()
        Local keyArray:Object[] = keySet.toArray()
        Local size:Int = keyArray.Length
        If 1 Then
            Local i:Int = 0
            #jl4
            While i < size
            Local name:String = String(keyArray[i])
            Local anyType:Object = hashMap_l.get(name)
            Local value:String = stringUtil_l.getNonNull(String(anyType))
            node_l.appendChild(ModDomHelper_S.createTextNode(document_l, name, value))
                i :+ 1
            Wend
        End If
        Return node_l
    End Function
End Type

