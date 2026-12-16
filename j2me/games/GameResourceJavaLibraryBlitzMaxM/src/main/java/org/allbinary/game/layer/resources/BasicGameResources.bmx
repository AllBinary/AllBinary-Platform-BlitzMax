' Generated Code Do Not Modify
' package org.allbinary.game.layer.resources
' juses LogUtil StringMaker StringUtil GameConfigurationCentral Exception CommonStrings GameGraphicsResourceUtil

Type BasicGameResources Extends JObject
    Field logUtil_t:LogUtil
    Field RESOURCE:String
    Field RESOURCE_DESTROY:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGameResources()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.RESOURCE = StringUtil_S.getInstance().EMPTY_STRING
        Self.RESOURCE_DESTROY = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_BasicGameResources:BasicGameResources()
        Self.jfields_BasicGameResources()
        Return Self
    End Method
    

    Method init(ROOT:String, SIZE_l:String[])
        Try
            Local scale:Int = GameConfigurationCentral_S.getInstance().SCALE.getValue().intValue()
            If (scale > 1) And ((scale - 1) < SIZE_l.Length) Then
                Self.append(ROOT, SIZE_l[scale - 1])
            Else
                Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Invalid Value: ").appendint(scale).toString())
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.INIT, e)
        End Try
    End Method
    

    Method append(ROOT:String, sizeString:String)
        Local DESTROY:String = "_destroy"
        Local string__l:String = Self.getString()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        BasicGameResources_S.jc().stringBuffer_t.append(string__l)
        BasicGameResources_S.jc().stringBuffer_t.append(sizeString)
        Self.RESOURCE = BasicGameResources_S.jc().stringBuffer_t.toString()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        BasicGameResources_S.jc().stringBuffer_t.append(DESTROY)
        BasicGameResources_S.jc().stringBuffer_t.append(string__l)
        BasicGameResources_S.jc().stringBuffer_t.append(sizeString)
        Self.RESOURCE_DESTROY = BasicGameResources_S.jc().stringBuffer_t.toString()
    End Method
    

    Method getString:String()
        Return GameGraphicsResourceUtil_S.getInstance().getName()
    End Method
End Type

Type BasicGameResources_S
    Global jinst:BasicGameResources_S
    Field stringBuffer_t:StringMaker

    Function jc:BasicGameResources_S()
        If jinst = Null Then
            jinst = New BasicGameResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.stringBuffer_t = New StringMaker.jinit_StringMaker()
    End Method
End Type

