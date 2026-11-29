' Generated Code Do Not Modify
' package org.osgi.framework
' juses NullUtil StringUtil RuntimeException

Type NullServiceReference Extends JObject

    Method jinit_NullServiceReference:NullServiceReference()
        Return Self
    End Method
    

    Method getProperty:Object(key:String)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method getPropertyKeys:String[]()
        Return StringUtil_S.getInstance().getArrayInstance()
    End Method
    

    Method compareTo:Int(o:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type NullServiceReference_S
    Global jinst:NullServiceReference_S

    Function jc:NullServiceReference_S()
        If jinst = Null Then
            jinst = New NullServiceReference_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

