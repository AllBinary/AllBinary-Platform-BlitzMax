' Generated Code Do Not Modify
' package org.allbinary.image.gui
' juses ImageIcon BufferedImage

Type ImageIconUnique Extends ImageIcon
    Field id_ImageIconUnique:Int
    

    Method jinit_ImageIconUnique:ImageIconUnique(bufferedImage_l:BufferedImage, index:Int)
        Self.jinit_ImageIcon(bufferedImage_l)
        Self.setId(index)
        Return Self
    End Method
    

    Method getId:Int()
        Return Self.id_ImageIconUnique
    End Method
    

    Method setId(id:Int)
        Self.id_ImageIconUnique = id
    End Method
End Type

Type ImageIconUnique_S
    Global jinst:ImageIconUnique_S

    Function jc:ImageIconUnique_S()
        If jinst = Null Then
            jinst = New ImageIconUnique_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

