' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollSelectionForm

Interface BuildMenuCompositeInterface
    Method getCurrentScrollSelectionForm:ScrollSelectionForm()
    Method setCurrentScrollSelectionForm(currentScrollSelectionForm:ScrollSelectionForm)
    Method getBuildingScrollSelectionForm:ScrollSelectionForm()
End Interface

Type BuildMenuCompositeInterface_S
    Global jinst:BuildMenuCompositeInterface_S

    Function jc:BuildMenuCompositeInterface_S()
        If jinst = Null Then
            jinst = New BuildMenuCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

