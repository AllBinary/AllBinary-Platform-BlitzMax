' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses Image

Type NullImage Extends JObject

    Method jinit_NullImage:NullImage()
        Return Self
    End Method
End Type

Type NullImage_S
    Global jinst:NullImage_S
    Field NULL_IMAGE_ARRAY:Image[]
    Field NULL_IMAGE:Image

    Function jc:NullImage_S()
        If jinst = Null Then
            jinst = New NullImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_IMAGE_ARRAY = New Image[0]
        Self.NULL_IMAGE = New Image.jinit_Image()
    End Method
End Type

