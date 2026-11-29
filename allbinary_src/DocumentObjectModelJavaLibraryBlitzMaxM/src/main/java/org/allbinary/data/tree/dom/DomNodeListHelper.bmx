' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses BasicArrayListD BasicArrayList DomNodeHelper NodeList

Type DomNodeListHelper Extends JObject

    Method jinit_DomNodeListHelper:DomNodeListHelper()
        Return Self
    End Method
End Type

Type DomNodeListHelper_S
    Global jinst:DomNodeListHelper_S

    Function jc:DomNodeListHelper_S()
        If jinst = Null Then
            jinst = New DomNodeListHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getVector:BasicArrayList(nodeList_l:NodeList)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            vector.add(DomNodeHelper_S.getTextNodeValue(nodeList_l.item(index)))
                index :+ 1
            Wend
        End If
        Return vector
    End Function
End Type

