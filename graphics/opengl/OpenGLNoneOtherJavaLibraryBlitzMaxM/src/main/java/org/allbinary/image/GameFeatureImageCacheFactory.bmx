' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageCacheFactory ImageCache

Type GameFeatureImageCacheFactory Extends JObject

    Method jinit_GameFeatureImageCacheFactory:GameFeatureImageCacheFactory()
        Return Self
    End Method
End Type

Type GameFeatureImageCacheFactory_S
    Global jinst:GameFeatureImageCacheFactory_S

    Function jc:GameFeatureImageCacheFactory_S()
        If jinst = Null Then
            jinst = New GameFeatureImageCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ImageCache()
        Return ImageCacheFactory_S.getInstance()
    End Function
    

    Function init()
        ImageCacheFactory_S.init()
    End Function
    

    Function releaseAll()
        ImageCacheFactory_S.getInstance().releaseAll()
    End Function
End Type

