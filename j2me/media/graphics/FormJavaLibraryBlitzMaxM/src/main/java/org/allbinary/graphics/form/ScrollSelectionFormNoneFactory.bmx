' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ScrollSelectionForm

Type ScrollSelectionFormNoneFactory Extends JObject

    Method jinit_ScrollSelectionFormNoneFactory:ScrollSelectionFormNoneFactory()
        Return Self
    End Method
End Type

Type ScrollSelectionFormNoneFactory_S
    Global jinst:ScrollSelectionFormNoneFactory_S

    Function jc:ScrollSelectionFormNoneFactory_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormNoneFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ScrollSelectionForm()
        Return ScrollSelectionForm_S.getNullScrollSelectionFormHorizontal()
    End Function
End Type

