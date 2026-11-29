' Generated Code Do Not Modify
' package org.platform
' juses RuntimeException InputStream Exception

Type OpenGLResources Extends JObject

    Method jinit_OpenGLResources:OpenGLResources()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method isExcluded:Int(name:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getIdentifier:Int(name:String, defType:String, defPackage:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method openRawResource:InputStream(id:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method openRawResourceFromName:InputStream(resourceName:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getResourceAsStream:InputStream(resourceName:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPackageName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLResources_S
    Global jinst:OpenGLResources_S
    Field instance:OpenGLResources

    Function jc:OpenGLResources_S()
        If jinst = Null Then
            jinst = New OpenGLResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLResources.jinit_OpenGLResources()
    End Method
    

    Function getInstance:OpenGLResources()
        Return OpenGLResources_S.jc().instance
    End Function
End Type

