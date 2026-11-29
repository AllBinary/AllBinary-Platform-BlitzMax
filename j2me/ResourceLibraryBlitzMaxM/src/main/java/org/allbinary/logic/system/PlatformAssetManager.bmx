' Generated Code Do Not Modify
' package org.allbinary.logic.system
' juses ResourceUtil InputStream Exception

Type PlatformAssetManager Extends JObject

    Method jinit_PlatformAssetManager:PlatformAssetManager()
        Return Self
    End Method
    

    Method getResourceAsStream:InputStream(resource:String)
        Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
        Local inputStream_l:InputStream = resourceUtil_l.getResourceAsStream(resource)
        Return inputStream_l
    End Method
End Type

Type PlatformAssetManager_S
    Global jinst:PlatformAssetManager_S
    Field instance:PlatformAssetManager

    Function jc:PlatformAssetManager_S()
        If jinst = Null Then
            jinst = New PlatformAssetManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PlatformAssetManager.jinit_PlatformAssetManager()
    End Method
    

    Function getInstance:PlatformAssetManager()
        Return PlatformAssetManager_S.jc().instance
    End Function
End Type

