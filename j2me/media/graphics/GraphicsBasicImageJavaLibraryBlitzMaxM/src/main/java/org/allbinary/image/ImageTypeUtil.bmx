' Generated Code Do Not Modify
' package org.allbinary.image
' juses BasicArrayListD BasicArrayList

Type ImageTypeUtil Extends JObject
    Field PNG:String
    Field JPG:String
    Field GIF:String
    Field list_ImageTypeUtil_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageTypeUtil()
        Self.PNG = "png"
        Self.JPG = "jpg"
        Self.GIF = "gif"
        Self.list_ImageTypeUtil_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ImageTypeUtil:ImageTypeUtil()
        Self.jfields_ImageTypeUtil()
        Self.list_ImageTypeUtil_t.add(Self.JPG)
        Self.list_ImageTypeUtil_t.add(Self.GIF)
        Self.list_ImageTypeUtil_t.add(Self.PNG)
        Return Self
    End Method
    

    Method isSupported:Int(mediaFileType:String)
        mediaFileType = (mediaFileType).ToLower()
        If 1 Then
            Local index:Int = Self.list_ImageTypeUtil_t.size() - 1
            #jl1
            While index >= 0
            Local name:String = String(Self.list_ImageTypeUtil_t.get(index))
            If (mediaFileType).Compare(name) = 0 Then
                Return True
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
End Type

Type ImageTypeUtil_S
    Global jinst:ImageTypeUtil_S
    Field SINGLETON:ImageTypeUtil

    Function jc:ImageTypeUtil_S()
        If jinst = Null Then
            jinst = New ImageTypeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ImageTypeUtil.jinit_ImageTypeUtil()
    End Method
    

    Function getInstance:ImageTypeUtil()
        Return ImageTypeUtil_S.jc().SINGLETON
    End Function
End Type

