' Generated Code Do Not Modify
' package org.allbinary.logic.system.loader
' juses NullUtil ClassLoader

Type WebappClassLoaderInfo Extends JObject
    

    Method jinit_WebappClassLoaderInfo:WebappClassLoaderInfo()
        Return Self
    End Method
End Type

Type WebappClassLoaderInfo_S
    Global jinst:WebappClassLoaderInfo_S
    Field classLoader_t:Object

    Function jc:WebappClassLoaderInfo_S()
        If jinst = Null Then
            jinst = New WebappClassLoaderInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.classLoader_t = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function setLoader(classLoader_l:ClassLoader)
        WebappClassLoaderInfo_S.jc().classLoader_t = classLoader_l
    End Function
    

    Function getLoader:ClassLoader()
        Return jcast_WebappClassLoaderInfo_classloader(WebappClassLoaderInfo_S.jc().classLoader_t)
    End Function
End Type

Function jcast_WebappClassLoaderInfo_classloader:ClassLoader(o:Object)
    Return ClassLoader(o)
End Function

