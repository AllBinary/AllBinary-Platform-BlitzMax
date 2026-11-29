' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses MIDlet AllBinaryMidlet Displayable

Interface MidletCompositeInterface
    Method setMidlet(midlet_l:MIDlet)
    Method getMidlet:AllBinaryMidlet()
    Method getDisplayable:Displayable()
End Interface

Type MidletCompositeInterface_S
    Global jinst:MidletCompositeInterface_S

    Function jc:MidletCompositeInterface_S()
        If jinst = Null Then
            jinst = New MidletCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

