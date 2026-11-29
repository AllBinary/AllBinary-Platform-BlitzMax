' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses TimeBase MediaException

Interface TimeBaseInterface
    Method getTimeBase:TimeBase()
    Method setTimeBase(timeBase_l:TimeBase)
End Interface

Type TimeBaseInterface_S
    Global jinst:TimeBaseInterface_S

    Function jc:TimeBaseInterface_S()
        If jinst = Null Then
            jinst = New TimeBaseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

