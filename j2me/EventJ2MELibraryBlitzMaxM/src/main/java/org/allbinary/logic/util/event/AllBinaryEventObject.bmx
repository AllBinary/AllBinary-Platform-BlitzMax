' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses NullUtil

Type AllBinaryEventObject Extends JObject
    Field source_AllBinaryEventObject:Object
    

    Method jinit_AllBinaryEventObject:AllBinaryEventObject(anyType:Object)
        Self.source_AllBinaryEventObject = anyType
        Return Self
    End Method
    

    Method getSource:Object()
        Return Self.source_AllBinaryEventObject
    End Method
    

    Method setSource(source:Object)
        Self.source_AllBinaryEventObject = source
    End Method
End Type

Type AllBinaryEventObject_S
    Global jinst:AllBinaryEventObject_S
    Field NULL_EVENT:AllBinaryEventObject

    Function jc:AllBinaryEventObject_S()
        If jinst = Null Then
            jinst = New AllBinaryEventObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_EVENT = New AllBinaryEventObject.jinit_AllBinaryEventObject(NullUtil_S.getInstance().NULL_OBJECT)
    End Method
End Type

