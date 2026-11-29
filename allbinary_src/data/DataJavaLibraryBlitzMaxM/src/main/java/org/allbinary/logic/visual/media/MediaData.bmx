' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses StdUtil HashMap MediaTypeData MediaDataFactory Exception

Type MediaData Extends JObject
    Field name_MediaData:String
    Field type__MediaData:String
    Field extension_MediaData:String
    

    Method jinit_MediaData:MediaData(a_Name:String)
        Self.name_MediaData = a_Name
        Self.extension_MediaData = "." + Self.name_MediaData
        Self.type__MediaData = MediaTypeData_S.getInstance().NOT_RESIZABLE_MEDIA
        MediaData_S.jc().hashMap_t.put(a_Name, Self)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_MediaData
    End Method
    

    Method getType:String()
        Return Self.type__MediaData
    End Method
    

    Method getExtension:String()
        Return Self.extension_MediaData
    End Method
    

    Method isConvertableTo:Int(mediaData_l:MediaData)
        If (Self = MediaDataFactory_S.getInstance().GIF) And (mediaData_l = MediaDataFactory_S.getInstance().JPG) Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Return Self.getName()
    End Method
End Type

Type MediaData_S
    Global jinst:MediaData_S
    Field hashMap_t:HashMap

    Function jc:MediaData_S()
        If jinst = Null Then
            jinst = New MediaData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashMap_t = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Function get:MediaData(a_Name:String)
        Local mediaData_l:MediaData = MediaData(MediaData_S.jc().hashMap_t.get(a_Name))
        If mediaData_l <> Null Then
            Return mediaData_l
        Else
            Throw New Exception.jinit_Exception("No Such MediaData")
        End If
        Return Null
    End Function
    

    Function getDefault:MediaData()
        Return MediaDataFactory_S.getInstance().JPG
    End Function
    

    Function toHashMap:HashMap()
        Return MediaData_S.jc().hashMap_t
    End Function
End Type

