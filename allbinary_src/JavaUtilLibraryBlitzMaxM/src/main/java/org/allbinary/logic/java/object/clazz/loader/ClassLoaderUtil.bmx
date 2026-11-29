' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType.clazz.loader
' juses ClassLoader Exception

Type ClassLoaderUtil Extends JObject
    

    Method jinit_ClassLoaderUtil:ClassLoaderUtil()
        Return Self
    End Method
End Type

Type ClassLoaderUtil_S
    Global jinst:ClassLoaderUtil_S

    Function jc:ClassLoaderUtil_S()
        If jinst = Null Then
            jinst = New ClassLoaderUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getName:String(anyType:Object)
        Local classLoader_l:ClassLoader = JR.className(anyType).getClassLoader()
        If classLoader_l <> Null Then
            Return ("ClassLoader: " + JR.className(classLoader_l))
        End If
        Throw New Exception.jinit_Exception("Unable to get ClassLoader")
    End Function
End Type

