' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components
' juses Component CommonStrings

Type ComponentFactory Extends JObject
    Field VGA:Component
    Field IDE:Component
    Field SCSI:Component
    Field BRIDGE:Component
    Field ETHERNET:Component
    Field USB:Component
    Field MULTIMEDIA:Component
    Field PCI:Component
    Field RAID:Component
    Field SMBUS:Component
    Field PIC:Component
    Field Class:Component
    Field UNKNOWN:Component

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ComponentFactory()
        Self.VGA = New Component.jinit_Component("VGA")
        Self.IDE = New Component.jinit_Component("IDE")
        Self.SCSI = New Component.jinit_Component("SCSI")
        Self.BRIDGE = New Component.jinit_Component("bridge")
        Self.ETHERNET = New Component.jinit_Component("Ethernet")
        Self.USB = New Component.jinit_Component("USB")
        Self.MULTIMEDIA = New Component.jinit_Component("Multimedia")
        Self.PCI = New Component.jinit_Component("PCI")
        Self.RAID = New Component.jinit_Component("RAID")
        Self.SMBUS = New Component.jinit_Component("SMBus")
        Self.PIC = New Component.jinit_Component("PIC")
        Self.Class = New Component.jinit_Component("Class")
        Self.UNKNOWN = New Component.jinit_Component(CommonStrings_S.getInstance().UNKNOWN)
    End Method

    Method jinit_ComponentFactory:ComponentFactory()
        Self.jfields_ComponentFactory()
        Return Self
    End Method
End Type

Type ComponentFactory_S
    Global jinst:ComponentFactory_S
    Field instance:ComponentFactory

    Function jc:ComponentFactory_S()
        If jinst = Null Then
            jinst = New ComponentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ComponentFactory.jinit_ComponentFactory()
    End Method
    

    Function getInstance:ComponentFactory()
        Return ComponentFactory_S.jc().instance
    End Function
End Type

