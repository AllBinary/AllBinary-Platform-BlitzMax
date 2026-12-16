' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses LogUtil AboutCommandProcessor BasicArrayListD BasicArrayList Desktop URI CommonStrings Exception CommandListener Command Canvas

Type WebCommandProcessor Extends JObject
    Field logUtil_t:LogUtil
    Field aboutCommandProcessor_WebCommandProcessor_t:AboutCommandProcessor
    Field list_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WebCommandProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.aboutCommandProcessor_WebCommandProcessor_t = AboutCommandProcessor_S.getInstance()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_WebCommandProcessor:WebCommandProcessor()
        Self.jfields_WebCommandProcessor()
        Return Self
    End Method
    

    Method process(midletCommandListener:CommandListener, command_l:Command, canvas_l:Canvas)
        Try
            If Desktop_S.isDesktopSupported() And Desktop_S.getDesktop().isSupported(Desktop_S.jc().Action.BROWSE) Then
                Desktop_S.getDesktop().browse(New URI.jinit_URI(String(Self.list_t.removeAt(0))))
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.PROCESS_t, e)
        End Try
    End Method
End Type

Type WebCommandProcessor_S
    Global jinst:WebCommandProcessor_S
    Field instance:WebCommandProcessor

    Function jc:WebCommandProcessor_S()
        If jinst = Null Then
            jinst = New WebCommandProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WebCommandProcessor.jinit_WebCommandProcessor()
    End Method
    

    Function getInstance:WebCommandProcessor()
        Return WebCommandProcessor_S.jc().instance
    End Function
End Type

