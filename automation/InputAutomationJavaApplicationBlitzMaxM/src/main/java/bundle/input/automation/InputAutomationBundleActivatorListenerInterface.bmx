' Generated Code Do Not Modify
' package bundle.input.automation
' juses Exception

Interface InputAutomationBundleActivatorListenerInterface
    Method registerAsService()
    Method useServices()
End Interface

Type InputAutomationBundleActivatorListenerInterface_S
    Global jinst:InputAutomationBundleActivatorListenerInterface_S

    Function jc:InputAutomationBundleActivatorListenerInterface_S()
        If jinst = Null Then
            jinst = New InputAutomationBundleActivatorListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

