' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput BasicGroupFactory

Type NullRTSFormInputFactory Extends JObject

    Method jinit_NullRTSFormInputFactory:NullRTSFormInputFactory()
        Return Self
    End Method
End Type

Type NullRTSFormInputFactory_S
    Global jinst:NullRTSFormInputFactory_S
    Field SINGLETON:RTSFormInput

    Function jc:NullRTSFormInputFactory_S()
        If jinst = Null Then
            jinst = New NullRTSFormInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RTSFormInput.jinit_RTSFormInput(BasicGroupFactory_S.getInstance().NONE_ARRAY)
    End Method
    

    Function getInstance:RTSFormInput()
        Return NullRTSFormInputFactory_S.jc().SINGLETON
    End Function
End Type

