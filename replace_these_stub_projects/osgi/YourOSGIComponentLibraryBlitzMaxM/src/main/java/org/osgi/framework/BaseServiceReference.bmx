' Generated Code Do Not Modify
' package org.osgi.framework
' juses ServiceReference RuntimeException

Type BaseServiceReference Extends JObject Implements ServiceReference

    Method jinit_BaseServiceReference:BaseServiceReference()
        Return Self
    End Method
    

    Method getProperty:Object(key:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPropertyKeys:String[]()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method compareTo:Int(o:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type BaseServiceReference_S
    Global jinst:BaseServiceReference_S

    Function jc:BaseServiceReference_S()
        If jinst = Null Then
            jinst = New BaseServiceReference_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

