' Generated Code Do Not Modify
' package org.allbinary.image
' juses LogUtil ImageFactory StdUtil ABHashtable BasicArrayList BasicArrayListD NullImage Image StringMaker RuntimeException Exception InputStream CommonSeps CommonLabels

Type ImageCacheBase Extends JObject
    Field logUtil_t:LogUtil
    Field imageFactory_t:ImageFactory
    Field hashtable_t:ABHashtable
    Field SIZE:Int
    Field widths:Int[]
    Field heights:Int[]
    Field listOfList:BasicArrayList[]
    Field availableListOfList:BasicArrayList[]
    Field volume:Int
    Field nextIndex:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCacheBase()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.imageFactory_t = ImageFactory_S.getInstance()
        Self.hashtable_t = StdUtil_S.getInstance().createHashtable()
        Self.SIZE = 128
        Self.widths = New Int[Self.SIZE]
        Self.heights = New Int[Self.SIZE]
        Self.listOfList = New BasicArrayList[Self.SIZE]
        Self.availableListOfList = New BasicArrayList[Self.SIZE]
        Self.volume = 0
        Self.nextIndex = 0
    End Method
    

    Method jinit_ImageCacheBase:ImageCacheBase()
        Self.jfields_ImageCacheBase()
        If 1 Then
            Local index:Int = Self.listOfList.Length - 1
            #jl1
            While index >= 0
            Self.listOfList[index] = New BasicArrayListD.jinit_BasicArrayListD()
                index :- 1
            Wend
        End If
        If 1 Then
            Local index:Int = Self.availableListOfList.Length - 1
            #jl2
            While index >= 0
            Self.availableListOfList[index] = New BasicArrayListD.jinit_BasicArrayListD()
                index :- 1
            Wend
        End If
        Return Self
    End Method
    

    Method getImage:Image(resourceId:Object)
        Local imageCanBeNull:Object = Self.hashtable_t.get(resourceId)
        If imageCanBeNull = Null Then
            Return NullImage_S.jc().NULL_IMAGE
        End If
        Return Image(imageCanBeNull)
    End Method
    

    Method releaseAll()
        If 1 Then
            Local index:Int = Self.listOfList.Length - 1
            #jl3
            While index >= 0
            Self.availableListOfList[index].clear()
            Self.availableListOfList[index].addAllList(Self.listOfList[index])
                index :- 1
            Wend
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("ImageCache: ").append(Self.toString()).toString(), Self, "releaseAll")
    End Method
    

    Method getIndexWH:Int(width:Int, height:Int)
        Local foundIndex:Int = -1
        Local size:Int = Self.widths.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            If (Self.widths[index] = width) And (Self.heights[index] = height) Then
                foundIndex = index
                Return foundIndex
            End If
                index :+ 1
            Wend
        End If
        Return foundIndex
    End Method
    

    Method getFromAvailable:Image(foundIndex:Int, width:Int, height:Int)
        If foundIndex <> -1 Then
            If Self.availableListOfList[foundIndex].size() > 0 Then
                Local list:BasicArrayList = Self.availableListOfList[foundIndex]
                Return Image(list.removeAt(list.size() - 1))
            End If
        End If
        Return NullImage_S.jc().NULL_IMAGE
    End Method
    

    Method get:Image(caller:String, width:Int, height:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWithKey:Image(key:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createImage:Image(caller:String, width:Int, height:Int)
        Return Self.imageFactory_t.createImage(caller, width, height)
    End Method
    

    Method createImageFromInputStream:Image(key:Object, inputStream_l:InputStream)
        Return Self.imageFactory_t.createImageFromInputStream(key, inputStream_l)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = Self.nextIndex - 1
            #jl5
            While index >= 0
            Local width:Int = Self.widths[index]
            Local height:Int = Self.heights[index]
            Local total:Int = Self.listOfList[index].size()
            Local totalAvailable:Int = Self.availableListOfList[index].size()
            stringBuffer.append(" w: ")
            stringBuffer.appendint(width)
            stringBuffer.append(" h: ")
            stringBuffer.appendint(height)
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            stringBuffer.append(CommonLabels_S.getInstance().TOTAL_LABEL)
            stringBuffer.appendint(total)
            stringBuffer.append(" available: ")
            stringBuffer.appendint(totalAvailable)
                index :- 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method getHashtableP:ABHashtable()
        Return Self.hashtable_t
    End Method
    

    Method init(image_l:Image)
    End Method
    

    Method initProgress()
    End Method
End Type

Type ImageCacheBase_S
    Global jinst:ImageCacheBase_S

    Function jc:ImageCacheBase_S()
        If jinst = Null Then
            jinst = New ImageCacheBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

