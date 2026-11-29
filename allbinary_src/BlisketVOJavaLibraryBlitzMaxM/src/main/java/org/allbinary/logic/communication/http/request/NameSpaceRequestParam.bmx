' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses LogUtil BasicArrayList HashMap BasicArrayListD StdUtil NameSpaceRequestParamData Exception Tokenizer LogConfigTypes LogConfigTypeFactory JInteger HtmlNameMathData StringUtil

Type NameSpaceRequestParam Extends JObject
    Field logUtil_t:LogUtil
    Field nameSpaceVector_NameSpaceRequestParam:BasicArrayList
    Field nameSpacePropertiesHashMap_NameSpaceRequestParam:HashMap
    Field value_NameSpaceRequestParam:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NameSpaceRequestParam()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NameSpaceRequestParam:NameSpaceRequestParam(nameSpace:String, value:String)
        Self.jfields_NameSpaceRequestParam()
        Self.nameSpaceVector_NameSpaceRequestParam = New BasicArrayListD.jinit_BasicArrayListD()
        Self.nameSpacePropertiesHashMap_NameSpaceRequestParam = StdUtil_S.getInstance().createHashMap()
        Self.value_NameSpaceRequestParam = value
        Local beginIndex:Int = JR.indexOf(nameSpace, NameSpaceRequestParamData_S.jc().NAME)
        If beginIndex < 0 Then
            Throw New Exception.jinit_Exception("Not a NameSpaceRequest")
        End If
        Local packages:String = (nameSpace)[(beginIndex + (NameSpaceRequestParamData_S.jc().NAME).Length) + (NameSpaceRequestParamData_S.jc().SEP).Length..]
        Local sepTokenizer:Tokenizer = New Tokenizer.jinit_Tokenizer(NameSpaceRequestParamData_S.jc().SEP)
        Local nameSpaceWithPropertiesVector:BasicArrayList = sepTokenizer.getTokensFromString(packages, New BasicArrayListD.jinit_BasicArrayListD())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("~nSep Tokens: " + nameSpaceWithPropertiesVector.toString(), Self, "NameSpaceRequestParam()")
        End If
        Local nameSpaceAndPropertiesTokenizer:Tokenizer = New Tokenizer.jinit_Tokenizer(NameSpaceRequestParamData_S.jc().PROPERTIES)
        Local packageIndex:Int = 0
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local index:Int = 0
        Local size:Int = nameSpaceWithPropertiesVector.size()
        #jl1
        While index < size
            Local nameSpaceWithProperties:String = String(nameSpaceWithPropertiesVector.get(JR.postAddI(index, 1)))
            list.clear()
            Local nameSpaceAndPropertiesVector:BasicArrayList = nameSpaceAndPropertiesTokenizer.getTokensFromString(nameSpaceWithProperties, list)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF("~nPackageName and PackageName Properties Tokens: " + nameSpaceAndPropertiesVector.toString(), Self, "NameSpaceRequestParam()")
            End If
            If nameSpaceAndPropertiesVector.size() > 0 Then
                Local packageName:String = String(nameSpaceAndPropertiesVector.get(0))
                If packageName = Null Then
                    Throw New Exception.jinit_Exception("Package Name Is Null")
                End If
                Self.nameSpaceVector_NameSpaceRequestParam.add(packageName)
                If nameSpaceAndPropertiesVector.size() > 1 Then
                    Local properties:String = String(nameSpaceAndPropertiesVector.get(1))
                    Local packagePropertiesHashMap:HashMap = Self.generatePackagePropertiesHashMap(properties)
                    Self.nameSpacePropertiesHashMap_NameSpaceRequestParam.put(JInteger_S.toString(packageIndex), packagePropertiesHashMap)
                End If
                packageIndex :+ 1
            End If
        Wend
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("NameSpace: " + Self.nameSpaceVector_NameSpaceRequestParam.toString(), Self, "NameSpaceRequestParam()")
        End If
        Return Self
    End Method
    

    Method getPackages:BasicArrayList()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("NameSpace: " + Self.nameSpaceVector_NameSpaceRequestParam.toString(), Self, "getPackages()")
        End If
        Return Self.nameSpaceVector_NameSpaceRequestParam
    End Method
    

    Method getPackageProperties:HashMap(packageIndex:Int)
        Local packagePropertiesHashMap:HashMap = HashMap(Self.nameSpacePropertiesHashMap_NameSpaceRequestParam.get(JInteger_S.toString(packageIndex)))
        If packagePropertiesHashMap = Null Then
            packagePropertiesHashMap = StdUtil_S.getInstance().createHashMap()
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("Package Properties: " + packagePropertiesHashMap.toString(), Self, "getPackagesProperties()")
        End If
        Return packagePropertiesHashMap
    End Method
    

    Method getValue:String()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Self.logUtil_t.putF("~nValue: " + Self.value_NameSpaceRequestParam, Self, "getValue()")
        End If
        Return Self.value_NameSpaceRequestParam
    End Method
    

    Method generatePackagePropertiesHashMap:HashMap(properties:String)
        Local propertiesTokenizer:Tokenizer = New Tokenizer.jinit_Tokenizer(NameSpaceRequestParamData_S.jc().PROPERTIESSEPARATOR)
        Local packagePropertiesHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        Local propertyVector:BasicArrayList = propertiesTokenizer.getTokensFromString(properties, New BasicArrayListD.jinit_BasicArrayListD())
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local propertyTokenizer:Tokenizer = New Tokenizer.jinit_Tokenizer(HtmlNameMathData_S.getInstance().EQUALS)
        Local index:Int = 0
        Local size:Int = propertyVector.size()
        #jl2
        While index < size
            Local property:String = String(propertyVector.get(index))
            list.clear()
            Local propertyNameValueVector:BasicArrayList = propertyTokenizer.getTokensFromString(property, list)
            Local index2:Int = 0
            #jl3
            While index2 < propertyNameValueVector.size()
                Local propertyName:String = String(propertyNameValueVector.get(JR.postAddI(index2, 1)))
                If propertyNameValueVector.size() > 1 Then
                    Local propertyValue:String = String(propertyNameValueVector.get(JR.postAddI(index2, 1)))
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                        Self.logUtil_t.putF((("~nProperty Name: " + propertyName) + "~nProperty Value: ") + propertyValue, Self, "generatePackagePropertiesHashMap()")
                    End If
                    packagePropertiesHashMap.put(propertyName, propertyValue)
                Else
                    packagePropertiesHashMap.put(propertyName, StringUtil_S.getInstance().EMPTY_STRING)
                End If
            Wend
        Wend
        Return packagePropertiesHashMap
    End Method
End Type

Type NameSpaceRequestParam_S
    Global jinst:NameSpaceRequestParam_S

    Function jc:NameSpaceRequestParam_S()
        If jinst = Null Then
            jinst = New NameSpaceRequestParam_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

