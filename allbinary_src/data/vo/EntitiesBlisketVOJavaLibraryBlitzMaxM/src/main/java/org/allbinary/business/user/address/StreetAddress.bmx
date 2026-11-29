' Generated Code Do Not Modify
' package org.allbinary.business.user.address
' juses LogUtil DomSearchHelper StreetAddressData Node DomNodeHelper Exception HttpServletRequest HashMap LogConfigTypes LogConfigTypeFactory StringUtil JBoolean StringMaker StringValidationUtil Document CommonStrings StdUtil Set ModDomHelper

Type StreetAddress Extends JObject
    Field logUtil_t:LogUtil
    Field id_StreetAddress:String
    Field name_StreetAddress:String
    Field street_StreetAddress:String
    Field city_StreetAddress:String
    Field state_StreetAddress:String
    Field code_StreetAddress:String
    Field country_StreetAddress:String
    Field isDefault_StreetAddress_f:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StreetAddress()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.isDefault_StreetAddress_f = False
    End Method
    

    Method jinit_StreetAddress:StreetAddress()
        Self.jfields_StreetAddress()
        Return Self
    End Method
    

    Method jinit_StreetAddress:StreetAddress(node_l:Node)
        Self.jfields_StreetAddress()
        Local nameNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().NAME, node_l.getChildNodes())
        Self.name_StreetAddress = DomNodeHelper_S.getTextNodeValue(nameNode)
        Local streetNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().STREET, node_l.getChildNodes())
        Self.street_StreetAddress = DomNodeHelper_S.getTextNodeValue(streetNode)
        Local cityNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().CITY, node_l.getChildNodes())
        Self.city_StreetAddress = DomNodeHelper_S.getTextNodeValue(cityNode)
        Local stateNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().STATE, node_l.getChildNodes())
        Self.state_StreetAddress = DomNodeHelper_S.getTextNodeValue(stateNode)
        Local codeNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().CODE, node_l.getChildNodes())
        Self.code_StreetAddress = DomNodeHelper_S.getTextNodeValue(codeNode)
        Local countryNode:Node = DomSearchHelper_S.getNode(StreetAddressData_S.jc().COUNTRY, node_l.getChildNodes())
        Self.country_StreetAddress = DomNodeHelper_S.getTextNodeValue(countryNode)
        Self.log()
        Return Self
    End Method
    

    Method jinit_StreetAddress:StreetAddress(streetAddress_l:StreetAddress)
        Self.jfields_StreetAddress()
        Self.id_StreetAddress = streetAddress_l.getId()
        Self.name_StreetAddress = streetAddress_l.getName()
        Self.street_StreetAddress = streetAddress_l.getStreet()
        Self.city_StreetAddress = streetAddress_l.getCity()
        Self.state_StreetAddress = streetAddress_l.getState()
        Self.code_StreetAddress = streetAddress_l.getCode()
        Self.country_StreetAddress = streetAddress_l.getCountry()
        Self.isDefault_StreetAddress_f = streetAddress_l.isDefault()
        Self.log()
        Return Self
    End Method
    

    Method jinit_StreetAddress:StreetAddress(request:HttpServletRequest)
        Self.jfields_StreetAddress()
        Self.setId(request.getParameter(StreetAddressData_S.jc().ID))
        Self.setName(request.getParameter(StreetAddressData_S.jc().NAME))
        Self.setStreet(request.getParameter(StreetAddressData_S.jc().STREET))
        Self.setCity(request.getParameter(StreetAddressData_S.jc().CITY))
        Self.setState(request.getParameter(StreetAddressData_S.jc().STATE))
        Self.setCode(request.getParameter(StreetAddressData_S.jc().CODE))
        Self.setCountry(request.getParameter(StreetAddressData_S.jc().COUNTRY))
        Self.log()
        Return Self
    End Method
    

    Method jinit_StreetAddress:StreetAddress(name:String, street:String, city:String, state:String, code:String, country:String)
        Self.jfields_StreetAddress()
        Self.name_StreetAddress = name
        Self.street_StreetAddress = street
        Self.city_StreetAddress = city
        Self.state_StreetAddress = state
        Self.code_StreetAddress = code
        Self.country_StreetAddress = country
        Self.log()
        Return Self
    End Method
    

    Method jinit_StreetAddress:StreetAddress(address:HashMap)
        Self.jfields_StreetAddress()
        Self.id_StreetAddress = String(address.get(StreetAddressData_S.jc().ID))
        Self.name_StreetAddress = String(address.get(StreetAddressData_S.jc().NAME))
        Self.street_StreetAddress = String(address.get(StreetAddressData_S.jc().STREET))
        Self.city_StreetAddress = String(address.get(StreetAddressData_S.jc().CITY))
        Self.state_StreetAddress = String(address.get(StreetAddressData_S.jc().STATE))
        Self.code_StreetAddress = String(address.get(StreetAddressData_S.jc().CODE))
        Self.country_StreetAddress = String(address.get(StreetAddressData_S.jc().COUNTRY))
        Local def:String = String(address.get(StreetAddressData_S.jc().DEFAULT_))
        If (def <> Null) And ((def).Compare(StreetAddressData_S.jc().DEFAULT_) = 0) Then
            Self.isDefault_StreetAddress_f = True
        Else
            Self.isDefault_StreetAddress_f = False
        End If
        Self.log()
        Return Self
    End Method
    

    Method log()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("Created Address: ~n" + JR.str(Self.toHashMap()), Self, "log")
        End If
    End Method
    

    Method setId(id:String)
        Self.id_StreetAddress = id
    End Method
    

    Method setName(name:String)
        Self.name_StreetAddress = name
    End Method
    

    Method setStreet(value:String)
        Self.street_StreetAddress = value
    End Method
    

    Method setCity(value:String)
        Self.city_StreetAddress = value
    End Method
    

    Method setState(value:String)
        Self.state_StreetAddress = value
    End Method
    

    Method setCode(value:String)
        Self.code_StreetAddress = value
    End Method
    

    Method setCountry(value:String)
        Self.country_StreetAddress = value
    End Method
    

    Method getName:String()
        Return Self.name_StreetAddress
    End Method
    

    Method getStreet:String()
        Return Self.street_StreetAddress
    End Method
    

    Method getCity:String()
        Return Self.city_StreetAddress
    End Method
    

    Method getState:String()
        Return Self.state_StreetAddress
    End Method
    

    Method getCode:String()
        Return Self.code_StreetAddress
    End Method
    

    Method getCountry:String()
        Return Self.country_StreetAddress
    End Method
    

    Method getId:String()
        Return Self.id_StreetAddress
    End Method
    

    Method isDefault:Int()
        Return Self.isDefault_StreetAddress_f
    End Method
    

    Method isEmpty:JBoolean()
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        If (((((((((((Self.getName() = Null) And ((Self.getName()).Compare(EMPTY_STRING) = 0)) And (Self.getStreet() = Null)) And ((Self.getStreet()).Compare(EMPTY_STRING) = 0)) And (Self.getCity() = Null)) And ((Self.getCity()).Compare(EMPTY_STRING) = 0)) And (Self.getState() = Null)) And ((Self.getState()).Compare(EMPTY_STRING) = 0)) And (Self.getCode() = Null)) And ((Self.getCode()).Compare(EMPTY_STRING) = 0)) And (Self.getCountry() = Null)) And ((Self.getCountry()).Compare(EMPTY_STRING) = 0) Then
            Return JBoolean_S.jc().TRUE_
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method isValid:JBoolean()
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        If (((((((((((Self.getName() = Null) Or ((Self.getName()).Compare(EMPTY_STRING) = 0)) Or (Self.getStreet() = Null)) Or ((Self.getStreet()).Compare(EMPTY_STRING) = 0)) Or (Self.getCity() = Null)) Or ((Self.getCity()).Compare(EMPTY_STRING) = 0)) Or (Self.getState() = Null)) Or ((Self.getState()).Compare(EMPTY_STRING) = 0)) Or (Self.getCode() = Null)) Or ((Self.getCode()).Compare(EMPTY_STRING) = 0)) Or (Self.getCountry() = Null)) Or ((Self.getCountry()).Compare(EMPTY_STRING) = 0) Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Address Failed To Validate - All fields must contain data.<br></br>")
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.getName(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid name")
            stringBuffer.append("<br></br>")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.getStreet(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid street")
            stringBuffer.append("<br></br>")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.getCity(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid city")
            stringBuffer.append("<br></br>")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.getState(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid state")
            stringBuffer.append("<br></br>")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.getCode(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid zipcode")
            stringBuffer.append("<br></br>")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.getCountry(), StreetAddressData_S.jc().MIN, StreetAddressData_S.jc().MAX)) Then
            stringBuffer.append("Please enter a valid country")
            stringBuffer.append("<br></br>")
        End If
        Return stringBuffer.toString()
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(StreetAddressData_S.jc().FORM)
            node_l.appendChild(Self.toXmlNode(document_l))
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "toValidationInfoNode", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(StreetAddressData_S.jc().ID, Self.id_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().NAME, Self.name_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().STREET, Self.street_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().CITY, Self.city_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().STATE, Self.state_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().CODE, Self.code_StreetAddress)
        hashMap_l.put(StreetAddressData_S.jc().COUNTRY, Self.country_StreetAddress)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local hashMap_l:HashMap = Self.toHashMap()
        Local keySet:Set = hashMap_l.keySet()
        Local keyArray:Object[] = keySet.toArray()
        Local size:Int = keyArray.Length
        Local node_l:Node = document_l.createElement(StreetAddressData_S.jc().ADDRESS)
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local name:String = String(keyArray[i])
            Local value:String = stringUtil_l.getNonNull(String(hashMap_l.get(name)))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type StreetAddress_S
    Global jinst:StreetAddress_S

    Function jc:StreetAddress_S()
        If jinst = Null Then
            jinst = New StreetAddress_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

