' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageCacheBase CommonStrings TsUtil GDResources StringMaker StringUtil RuntimeException Image NullImage Exception ResourceUtil InputStream Memory Thread J2MEUtil

Type ImageCache Extends ImageCacheBase
    Field commonStrings_t:CommonStrings
    Field tsUtil_ImageCache_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCache()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.tsUtil_ImageCache_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_ImageCache:ImageCache()
        Self.jinit_ImageCacheBase()
        Self.jfields_ImageCache()
        Return Self
    End Method
    

    Method addListener(renderer:Object)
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
            Local widths:Int[] = Self.widths
            If Self.nextIndex > (widths.Length - 1) Then
                If foundIndex = -1 Then
                    foundIndex = Self.nextIndex
                    widths[Self.nextIndex] = width
                    Self.heights[Self.nextIndex] = height
                    Self.nextIndex :+ 1
                End If
                Self.listOfList[foundIndex].add(image_l)
            End If
        End If
        Return image_l
    End Method
    

    Method getWithKey:Image(key:Object)
        Local image_l:Image = Self.getImage(key)
        If image_l = NullImage_S.jc().NULL_IMAGE Then
            Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
            Local resourceInputStream:InputStream = resourceUtil_l.getResourceAsStream(String(key))
            If resourceInputStream = Null Then
                Throw New RuntimeException.jinit_RuntimeException(New StringMaker.jinit_StringMaker().append("Image resource is not available for key: ").append(StringUtil_S.getInstance().toString(key)).toString())
            End If
            Try
                image_l = Self.createImageFromInputStream(key, resourceInputStream)
            Catch e:Exception
                Self.logUtil_t.put("Exception: Trying Again After GC", Self, Self.commonStrings_t.GET, e)
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("InputStream: ").append(StringUtil_S.getInstance().toString(resourceInputStream)).toString(), Self, Self.commonStrings_t.GET)
                Self.tsUtil_ImageCache_t.gc()
                Self.tsUtil_ImageCache_t.gc()
                Self.logUtil_t.putF(Memory_S.getInfo(), Self, Self.commonStrings_t.GET)
                Thread_S.sleep(100)
                image_l = Self.createImageFromInputStream(key, resourceInputStream)
            End Try
            If J2MEUtil_S.isHTML() Then
            Else
                resourceInputStream.close()
            End If
            Self.hashtable_t.put(key, image_l)
        End If
        Return image_l
    End Method
    

    Method loadImageForAnimation()
    End Method
    

    Method progressEnded()
    End Method
    

    Method runTask()
    End Method
    

    Method isLazy:Int()
        Return False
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

