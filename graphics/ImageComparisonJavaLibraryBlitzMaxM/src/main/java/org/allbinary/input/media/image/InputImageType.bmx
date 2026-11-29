' Generated Code Do Not Modify
' package org.allbinary.input.media.image
' juses StdUtil HashMap BasicArrayListD BasicArrayList

Type InputImageType Extends JObject
    Field name_InputImageType:String
    Field index_InputImageType:Int
    

    Method jinit_InputImageType:InputImageType(name:String, index:Int)
        Self.name_InputImageType = name
        Self.index_InputImageType = index
        InputImageType_S.jc().TYPE_VECTOR.add(Self)
        InputImageType_S.jc().hashMap_t.put(Self.getName(), Self)
        Return Self
    End Method
    

    Method toString:String()
        Return ("ImageType: " + Self.getName())
    End Method
    

    Method getName:String()
        Return Self.name_InputImageType
    End Method
    

    Method getIndex:Int()
        Return Self.index_InputImageType
    End Method
End Type

Type InputImageType_S
    Global jinst:InputImageType_S
    Field hashMap_t:HashMap
    Field TYPE_VECTOR:BasicArrayList
    Field CAPTURE:InputImageType
    Field COMPARISON:InputImageType
    Field MOTION:InputImageType

    Function jc:InputImageType_S()
        If jinst = Null Then
            jinst = New InputImageType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashMap_t = StdUtil_S.getInstance().createHashMap()
        Self.TYPE_VECTOR = New BasicArrayListD.jinit_BasicArrayListD()
        Self.CAPTURE = New InputImageType.jinit_InputImageType("Capture", 0)
        Self.COMPARISON = New InputImageType.jinit_InputImageType("Comparison", 1)
        Self.MOTION = New InputImageType.jinit_InputImageType("Motion", 2)
    End Method
    

    Function getInstance:InputImageType(imageTypeString:String)
        Return InputImageType(InputImageType_S.jc().hashMap_t.get(imageTypeString))
    End Function
    

    Function getAllAsVector:BasicArrayList()
        Return InputImageType_S.jc().TYPE_VECTOR
    End Function
End Type

