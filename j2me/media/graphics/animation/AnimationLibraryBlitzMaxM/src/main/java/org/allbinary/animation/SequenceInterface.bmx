' Generated Code Do Not Modify
' package org.allbinary.animation
' juses

Interface SequenceInterface
    Method setSequence(sequence:Int[])
    Method getSequence:Int[]()
End Interface

Type SequenceInterface_S
    Global jinst:SequenceInterface_S

    Function jc:SequenceInterface_S()
        If jinst = Null Then
            jinst = New SequenceInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

