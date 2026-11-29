' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageUtil BufferedImage Graphics2D

Type BufferedImageUtil2 Extends JObject
    Field imageUtil_BufferedImageUtil2_t:ImageUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BufferedImageUtil2()
        Self.imageUtil_BufferedImageUtil2_t = ImageUtil_S.getInstance()
    End Method

    Method jinit_BufferedImageUtil2:BufferedImageUtil2()
        Self.jfields_BufferedImageUtil2()
        Return Self
    End Method
    

    Method createSpriteImage:BufferedImage(bufferedImageArray:BufferedImage[])
        Local columns:Int = bufferedImageArray.Length
        Local max:Int = columns
        Local rows:Int = 0
        If bufferedImageArray.Length < columns Then
            columns = bufferedImageArray.Length
        End If
        rows = (bufferedImageArray.Length / columns)
        If (bufferedImageArray.Length Mod columns) <> 0 Then
            rows :+ 1
        End If
        Local bufferedImage_l:BufferedImage = Self.imageUtil_BufferedImageUtil2_t.create(bufferedImageArray[0].getWidth(Null) * columns, bufferedImageArray[0].getHeight(Null) * rows)
        Local g:Graphics2D = bufferedImage_l.createGraphics()
        Local columnIndex:Int = 0
        Local rowIndex:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageArray.Length
            If ((index / max) <> 0) And ((index Mod max) = 0) Then
                rowIndex :+ 1
                columnIndex = 0
            End If
            g.drawImage(bufferedImageArray[index], bufferedImageArray[index].getWidth(Null) * columnIndex, bufferedImageArray[index].getHeight(Null) * rowIndex, bufferedImageArray[index].getWidth(Null), bufferedImageArray[index].getHeight(Null), Null)
            columnIndex :+ 1
                index :+ 1
            Wend
        End If
        g.dispose()
        Return bufferedImage_l
    End Method
End Type

Type BufferedImageUtil2_S
    Global jinst:BufferedImageUtil2_S
    Field instance:BufferedImageUtil2

    Function jc:BufferedImageUtil2_S()
        If jinst = Null Then
            jinst = New BufferedImageUtil2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BufferedImageUtil2.jinit_BufferedImageUtil2()
    End Method
    

    Function getInstance:BufferedImageUtil2()
        Return BufferedImageUtil2_S.jc().instance
    End Function
End Type

