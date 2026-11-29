' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageCacheBase LogUtil CommonStrings ABSystemWrapper TsUtil Image NullImage Exception ResourceUtil JInteger InputStream Memory StringMaker Thread GDResources StringUtil RuntimeException

Type ImageCache Extends ImageCacheBase
    ' logUtil is the field of ImageCacheBase
    Field commonStrings_t:CommonStrings
    Field systemWrapper_ImageCache:ABSystemWrapper
    Field tsUtil_ImageCache_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCache()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.systemWrapper_ImageCache = ABSystemWrapper_S.getInstance()
        Self.tsUtil_ImageCache_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_ImageCache:ImageCache()
        Self.jinit_ImageCacheBase()
        Self.jfields_ImageCache()
        Return Self
    End Method
    

    Method get:Image(caller:String, width:Int, height:Int)
        Local foundIndex:Int = Self.getIndexWH(width, height)
        Local image_l:Image = Self.getFromAvailable(foundIndex, width, height)
        If image_l = NullImage_S.jc().NULL_IMAGE Then
            Self.volume :+ width * height
            If Self.volume > 32000 Then
                Self.tsUtil_ImageCache_t.gc()
                Self.volume = 0
            End If
            image_l = Self.createImage(caller, width, height)
            If foundIndex = -1 Then
                foundIndex = Self.nextIndex
                Self.widths[Self.nextIndex] = width
                Self.heights[Self.nextIndex] = height
                Self.nextIndex :+ 1
            End If
            Self.listOfList[foundIndex].add(image_l)
        End If
        Return image_l
    End Method
    

    Method get:Image(key:Object)
        Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
        Local resourceId:JInteger = resourceUtil_l.getResourceId(String(key))
        Local image_l:Image = Self.getImage(resourceId)
        If image_l = NullImage_S.jc().NULL_IMAGE Then
            Local inputStream_l:InputStream = Null
            Try
                Self.logUtil_t.putF(Memory_S.getInfo(), Self, Self.commonStrings_t.GET)
                image_l = Self.createImage(key, inputStream_l)
            Catch e:Exception
                Self.logUtil_t.put("Exception: Trying Again After GC", Self, Self.commonStrings_t.GET, e)
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("InputStream: ").append(inputStream_l.toString()).toString(), Self, Self.commonStrings_t.GET)
                Self.tsUtil_ImageCache_t.gc()
                Self.tsUtil_ImageCache_t.gc()
                Self.logUtil_t.putF(Memory_S.getInfo(), Self, Self.commonStrings_t.GET)
                Thread_S.sleep(100)
                image_l = Self.createImage(key, inputStream_l)
            End Try
            Self.hashtable.put(resourceId, image_l)
        End If
        Return image_l
    End Method
    

    Method getIndex:Int(key:Object)
        Local gdResources_l:GDResources = GDResources_S.getInstance()
        Local resourceStringArray:String[] = gdResources_l.resourceStringArray
        Local size:Int = resourceStringArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If resourceStringArray[index] = key Then
                Return index
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("unable to find key: ").append(StringUtil_S.getInstance().toString(key)).toString(), Self, Self.commonStrings_t.RUN)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createImage:Image(key:Object, inputStream_l:InputStream)
        Return Image_S.createImageLater(String(key), -1, -1)
    End Method
    

    Method isLazy:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type ImageCache_S
    Global jinst:ImageCache_S
    Field NULL_IMAGE_CACHE:ImageCache

    Function jc:ImageCache_S()
        If jinst = Null Then
            jinst = New ImageCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_IMAGE_CACHE = New ImageCache.jinit_ImageCache()
    End Method
End Type

