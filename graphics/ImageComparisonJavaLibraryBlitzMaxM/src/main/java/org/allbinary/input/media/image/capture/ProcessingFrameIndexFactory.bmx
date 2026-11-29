' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses

Type ProcessingFrameIndexFactory Extends JObject
    

    Method jinit_ProcessingFrameIndexFactory:ProcessingFrameIndexFactory()
        Return Self
    End Method
End Type

Type ProcessingFrameIndexFactory_S
    Global jinst:ProcessingFrameIndexFactory_S
    Field currentFrame:Long

    Function jc:ProcessingFrameIndexFactory_S()
        If jinst = Null Then
            jinst = New ProcessingFrameIndexFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.currentFrame = 0:Long
    End Method
    

    Function next_:Long()
        Return JR.postAddL(ProcessingFrameIndexFactory_S.jc().currentFrame, 1)
    End Function
End Type

