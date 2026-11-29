' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageProcessorInputCompositeInterface BufferedImage IOException

Interface ImageProcessedVisitor Extends ImageProcessorInputCompositeInterface
    Method visit(generatedBufferedImage:BufferedImage, nameEnding:String, index:Int)
End Interface

Type ImageProcessedVisitor_S
    Global jinst:ImageProcessedVisitor_S

    Function jc:ImageProcessedVisitor_S()
        If jinst = Null Then
            jinst = New ImageProcessedVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

