' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.linux
' juses LogUtil ComponentFactory PCI HardwareComponentInterface Video Usb HardDriveController Media Bridge Ethernet Unknown CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type PCComponentFactory Extends JObject
    Field logUtil_t:LogUtil
    Field componentFactory_PCComponentFactory_t:ComponentFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PCComponentFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.componentFactory_PCComponentFactory_t = ComponentFactory_S.getInstance()
    End Method
    

    Method jinit_PCComponentFactory:PCComponentFactory()
        Self.jfields_PCComponentFactory()
        Return Self
    End Method
    

    Method getInstance:HardwareComponentInterface(component:String, componentData:String)
        Try
            If component <> Null Then
                If (component).Compare(Self.componentFactory_PCComponentFactory_t.ETHERNET.toString()) = 0 Then
                    Return HardwareComponentInterface(New Ethernet.jinit_Ethernet(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.BRIDGE.toString()) = 0 Then
                    Return HardwareComponentInterface(New Bridge.jinit_Bridge(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.IDE.toString()) = 0 Then
                    Return HardwareComponentInterface(New HardDriveController.jinit_HardDriveController(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.MULTIMEDIA.toString()) = 0 Then
                    Return HardwareComponentInterface(New Media.jinit_Media(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.SCSI.toString()) = 0 Then
                    Return HardwareComponentInterface(New HardDriveController.jinit_HardDriveController(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.USB.toString()) = 0 Then
                    Return HardwareComponentInterface(New Usb.jinit_Usb(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.VGA.toString()) = 0 Then
                    Return HardwareComponentInterface(New Video.jinit_Video(componentData))
                ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.PCI.toString()) = 0 Then
                    Return HardwareComponentInterface(New PCI.jinit_PCI(componentData))
                End If
            End If
            Return HardwareComponentInterface(New Unknown.jinit_Unknown(componentData))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return New Unknown.jinit_Unknown(commonStrings_l.EXCEPTION)
        End Try
        Return Null
    End Method
    

    Method getComponentType:String(component:String)
        If JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.ETHERNET.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.ETHERNET.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.BRIDGE.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.BRIDGE.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.IDE.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.IDE.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.MULTIMEDIA.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.MULTIMEDIA.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.SCSI.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.SCSI.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.USB.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.USB.toString()
        ElseIf JR.indexOf(component, Self.componentFactory_PCComponentFactory_t.VGA.toString()) >= 0 Then
            Return Self.componentFactory_PCComponentFactory_t.VGA.toString()
        ElseIf (component).Compare(Self.componentFactory_PCComponentFactory_t.PCI.toString()) = 0 Then
            Return Self.componentFactory_PCComponentFactory_t.PCI.toString()
        End If
        Return Self.componentFactory_PCComponentFactory_t.UNKNOWN.toString()
    End Method
End Type

Type PCComponentFactory_S
    Global jinst:PCComponentFactory_S
    Field instance:PCComponentFactory

    Function jc:PCComponentFactory_S()
        If jinst = Null Then
            jinst = New PCComponentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PCComponentFactory.jinit_PCComponentFactory()
    End Method
    

    Function getInstance:PCComponentFactory()
        Return PCComponentFactory_S.jc().instance
    End Function
End Type

