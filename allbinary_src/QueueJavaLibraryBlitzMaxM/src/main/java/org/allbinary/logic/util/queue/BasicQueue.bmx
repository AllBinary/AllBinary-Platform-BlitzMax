' Generated Code Do Not Modify
' package org.allbinary.logic.util.queue
' juses BasicArrayListD BasicArrayList Exception

Type BasicQueue Extends JObject
    Field queueVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicQueue()
        Self.queueVector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicQueue:BasicQueue()
        Self.jfields_BasicQueue()
        Return Self
    End Method
    

    Method offer:Int(anyType:Object)
        Self.queueVector.add(anyType)
        Return True
    End Method
    

    Method remove(anyType:Object)
        Self.queueVector.remove(anyType)
    End Method
    

    Method removeLast:Object()
        Local anyType:Object = Self.queueVector.get(Self.queueVector.size() - 1)
        Self.queueVector.remove(anyType)
        Return anyType
    End Method
End Type

Type BasicQueue_S
    Global jinst:BasicQueue_S

    Function jc:BasicQueue_S()
        If jinst = Null Then
            jinst = New BasicQueue_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

