' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.osgi
' juses OSGIServiceVisitorInterface LogUtil CommonStrings OSGIServiceInterface InputAutomationModuleService InputAutomationModuleFactoryInterface InputAutomationJFrame InputAutomationConfigurationUtil JBoolean Exception

Type InputAutomationModuleOSGIServiceVisitor Extends JObject Implements OSGIServiceVisitorInterface
    Field logUtil_t:LogUtil
    Field commonStrings_InputAutomationModuleOSGIServiceVisitor_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleOSGIServiceVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InputAutomationModuleOSGIServiceVisitor_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleOSGIServiceVisitor:InputAutomationModuleOSGIServiceVisitor()
        Self.jfields_InputAutomationModuleOSGIServiceVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return Self.visit(OSGIServiceInterface(anyType))
    End Method
    

    Method visit:JBoolean(osgiServiceInterface_l:OSGIServiceInterface)
        Try
            Local inputAutomationModuleService_l:InputAutomationModuleService = InputAutomationModuleService(osgiServiceInterface_l)
            Local inputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[] = inputAutomationModuleService_l.getInputAutomationModuleInterfaceArray()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < inputAutomationModuleInterfaceArray.Length
                InputAutomationJFrame_S.getInstance().onAdd(InputAutomationConfigurationUtil_S.getChangeEvent(inputAutomationModuleInterfaceArray[index]))
                    index :+ 1
                Wend
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_InputAutomationModuleOSGIServiceVisitor_t.EXCEPTION, Self, "visit", e)
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type InputAutomationModuleOSGIServiceVisitor_S
    Global jinst:InputAutomationModuleOSGIServiceVisitor_S

    Function jc:InputAutomationModuleOSGIServiceVisitor_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleOSGIServiceVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

