' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses InputAutomationServiceConsumer InputAutomationRobotServiceInterface InputAutomationRobotOSGIServiceVisitor BundleContext

Type InputAutomationRobotServiceConsumer Extends InputAutomationServiceConsumer
    

    Method jinit_InputAutomationRobotServiceConsumer:InputAutomationRobotServiceConsumer(bundleContext_l:BundleContext)
        Self.jinit_InputAutomationServiceConsumer("InputAutomationRobotServiceInterface".getName(), bundleContext_l, New InputAutomationRobotOSGIServiceVisitor.jinit_InputAutomationRobotOSGIServiceVisitor())
        Return Self
    End Method
End Type

Type InputAutomationRobotServiceConsumer_S
    Global jinst:InputAutomationRobotServiceConsumer_S

    Function jc:InputAutomationRobotServiceConsumer_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotServiceConsumer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

