' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageProcessorInput

Interface ImageProcessorInputCompositeInterface
    Method getImageProcessorInput:ImageProcessorInput()
    Method setImageProcessorInput(imageProcessorInput_l:ImageProcessorInput)
End Interface

Type ImageProcessorInputCompositeInterface_S
    Global jinst:ImageProcessorInputCompositeInterface_S

    Function jc:ImageProcessorInputCompositeInterface_S()
        If jinst = Null Then
            jinst = New ImageProcessorInputCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

