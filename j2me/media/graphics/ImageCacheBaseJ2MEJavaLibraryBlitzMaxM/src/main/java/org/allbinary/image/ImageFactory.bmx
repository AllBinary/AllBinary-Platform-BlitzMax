' Generated Code Do Not Modify
' package org.allbinary.image
' juses Image Exception MIDPUtil InputStream

Type ImageFactory Extends JObject

    Method jinit_ImageFactory:ImageFactory()
        Return Self
    End Method
    

    Method createImageUrl:Image(url:String)
        Return Image_S.createImage(url)
    End Method
    

    Method createImage:Image(caller:String, width:Int, height:Int)
        Return MIDPUtil_S.getInstance().createImageWH(width, height)
    End Method
    

    Method createImageFromInputStream:Image(key:Object, inputStream_l:InputStream)
        Local image_l:Image = MIDPUtil_S.getInstance().createImageFromInputStream(inputStream_l)
        Return image_l
    End Method
    

    Method createImageFromInputStream:Image(inputStream_l:InputStream)
        Return MIDPUtil_S.getInstance().createImageFromInputStream(inputStream_l)
    End Method
End Type

Type ImageFactory_S
    Global jinst:ImageFactory_S
    Field instance:ImageFactory

    Function jc:ImageFactory_S()
        If jinst = Null Then
            jinst = New ImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageFactory.jinit_ImageFactory()
    End Method
    

    Function getInstance:ImageFactory()
        Return ImageFactory_S.jc().instance
    End Function
End Type

