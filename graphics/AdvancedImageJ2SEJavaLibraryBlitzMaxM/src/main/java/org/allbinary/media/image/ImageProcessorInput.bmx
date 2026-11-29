' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses BufferedImage File Exception

Type ImageProcessorInput Extends JObject
    Field bufferedImageArray_ImageProcessorInput:BufferedImage[]
    Field files_ImageProcessorInput:File[]
    

    Method jinit_ImageProcessorInput:ImageProcessorInput(files:File[], bufferedImageArray:BufferedImage[])
        
        Self.bufferedImageArray_ImageProcessorInput = bufferedImageArray
        Self.files_ImageProcessorInput = files
        Return Self
    End Method
    

    Method getBufferedImageArray:BufferedImage[]()
        Return Self.bufferedImageArray_ImageProcessorInput
    End Method
    

    Method getFiles:File[]()
        Return Self.files_ImageProcessorInput
    End Method
End Type

Type ImageProcessorInput_S
    Global jinst:ImageProcessorInput_S

    Function jc:ImageProcessorInput_S()
        If jinst = Null Then
            jinst = New ImageProcessorInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

