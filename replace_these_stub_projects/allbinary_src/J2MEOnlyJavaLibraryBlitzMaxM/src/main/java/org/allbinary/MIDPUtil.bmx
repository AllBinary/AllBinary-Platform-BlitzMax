' Generated Code Do Not Modify
' package org.allbinary
' juses Image InputStream IOException Manager Player MediaException Form Item

Type MIDPUtil Extends JObject

    Method jinit_MIDPUtil:MIDPUtil()
        Return Self
    End Method
    

    Method createImageWH:Image(width:Int, height:Int)
        Return Image_S.createImageWH(width, height)
    End Method
    

    Method createImageFromByteArray:Image(imageData:Int[], imageOffset:Int, imageLength:Int)
        Return Image_S.createImageFromByteArray(imageData, imageOffset, imageLength)
    End Method
    

    Method createImageFromInputStream:Image(inputStream_l:InputStream)
        Return Image_S.createImageFromInputStream(inputStream_l)
    End Method
    

    Method createPlayerFromInputStream:Player(inputStream_l:InputStream, type_:String)
        Return Manager_S.createPlayerFromInputStream(inputStream_l, type_)
    End Method
    

    Method appendItem:Int(form_l:Form, item_l:Item)
        Return form_l.appendItem(item_l)
    End Method
End Type

Type MIDPUtil_S
    Global jinst:MIDPUtil_S
    Field instance:MIDPUtil

    Function jc:MIDPUtil_S()
        If jinst = Null Then
            jinst = New MIDPUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MIDPUtil.jinit_MIDPUtil()
    End Method
    

    Function getInstance:MIDPUtil()
        Return MIDPUtil_S.jc().instance
    End Function
End Type

