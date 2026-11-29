' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.area
' juses AdvertisementAreaConstraintsInterface DisplayInBrowserContraintsInterface TwoDimensionalConstraintInterface DomSearchHelper AdvertisementAreaData Node DisplayInBrowserContraints TwoDimensionalConstraint Document Exception

Type AdvertisementAreaConstraints Extends JObject Implements AdvertisementAreaConstraintsInterface
    Field displayInBrowserContraintsInterface_AdvertisementAreaConstraints_t:DisplayInBrowserContraintsInterface
    Field twoDimensionConstraintsInterface_AdvertisementAreaConstraints:TwoDimensionalConstraintInterface
    

    Method jinit_AdvertisementAreaConstraints:AdvertisementAreaConstraints(document_l:Document)
        Local node_l:Node = DomSearchHelper_S.getNode(AdvertisementAreaData_S.getInstance().NAME, document_l.getChildNodes())
        Self.displayInBrowserContraintsInterface_AdvertisementAreaConstraints_t = New DisplayInBrowserContraints.jinit_DisplayInBrowserContraints(node_l)
        Self.twoDimensionConstraintsInterface_AdvertisementAreaConstraints = New TwoDimensionalConstraint.jinit_TwoDimensionalConstraint(node_l)
        Return Self
    End Method
    

    Method setDisplayInBrowserContraints(displayInBrowserContraintsInterface_l:DisplayInBrowserContraintsInterface)
        Self.displayInBrowserContraintsInterface_AdvertisementAreaConstraints_t = displayInBrowserContraintsInterface_l
    End Method
    

    Method getTwoDimensionContraints(twoDimensionConstraintsInterface:TwoDimensionalConstraintInterface)
        Self.twoDimensionConstraintsInterface_AdvertisementAreaConstraints = twoDimensionConstraintsInterface
    End Method
    

    Method getDisplayInBrowserContraints:DisplayInBrowserContraintsInterface()
        Return Self.displayInBrowserContraintsInterface_AdvertisementAreaConstraints_t
    End Method
    

    Method getTwoDimensionContraints:TwoDimensionalConstraintInterface()
        Return Self.twoDimensionConstraintsInterface_AdvertisementAreaConstraints
    End Method
End Type

Type AdvertisementAreaConstraints_S
    Global jinst:AdvertisementAreaConstraints_S

    Function jc:AdvertisementAreaConstraints_S()
        If jinst = Null Then
            jinst = New AdvertisementAreaConstraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

