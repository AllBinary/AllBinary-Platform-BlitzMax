' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses TransactionResultInterface LogUtil CommonStrings HashMap Tokenizer CommonSeps BasicArrayListD BasicArrayList ABHashtable Exception PaymentTransactionKeysFactory StringUtil

Type TransactionResult Extends JObject Implements TransactionResultInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field keyValuePairs_TransactionResult:HashMap
    Field result_TransactionResult:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionResult()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransactionResult:TransactionResult(result:String)
        Self.jfields_TransactionResult()
        Try
            Self.result_TransactionResult = result
            Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(CommonSeps_S.getInstance().AMPERSAND)
            Local tokens:BasicArrayList = tokenizer_l.getTokensFromString(result, New BasicArrayListD.jinit_BasicArrayListD())
            Local tokenizer2:Tokenizer = New Tokenizer.jinit_Tokenizer(CommonSeps_S.getInstance().EQUALS)
            Local hashtable:ABHashtable = tokenizer2.getTokens(tokens)
            Self.keyValuePairs_TransactionResult.putAll(hashtable)
        Catch e:Exception
            Local exceptionMessage:String = "TransactionResult Constructor Failed"
            Self.logUtil_t.putF(exceptionMessage, Self, Self.commonStrings_t.CONSTRUCTOR)
        End Try
        Return Self
    End Method
    

    Method jinit_TransactionResult:TransactionResult(keyValuePairs:HashMap)
        Self.jfields_TransactionResult()
        keyValuePairs = keyValuePairs
        Self.result_TransactionResult = "Needs to have the hashmap converted to string for other constructor"
        Return Self
    End Method
    

    Method toString:String()
        Return Self.result_TransactionResult
    End Method
    

    Method toHashMap:HashMap()
        Return Self.keyValuePairs_TransactionResult
    End Method
    

    Method getAllPossibleKeys:BasicArrayList()
        Local paymentTransactionKeysFactory_l:PaymentTransactionKeysFactory = PaymentTransactionKeysFactory_S.getInstance()
        Local verisignResponseKeys:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.RESULT.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.PNREF.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.RESPMSG.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.AUTHCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.AVSADDR.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.AVSZIP.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.ORIGRESULT.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.STATUS.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.FRAUDCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.FRAUDMSG.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.ERRCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.SCORE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.REASON1.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.REASON2.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.REASON3.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION1.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION2.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION3.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION4.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION5.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION6.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory_l.EXCEPTION7.toString())
        Return verisignResponseKeys
    End Method
    

    Method getValues:BasicArrayList()
        Local keyVector:BasicArrayList = Self.getAllPossibleKeys()
        Local valueVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = keyVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local key:String = String(keyVector.get(i))
            If Self.keyValuePairs_TransactionResult.containsKey(key) Then
                valueVector.add(Self.keyValuePairs_TransactionResult.get(key))
            Else
                Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
                valueVector.add(stringUtil_l.EMPTY_STRING)
            End If
                i :+ 1
            Wend
        End If
        Return valueVector
    End Method
    

    Method getPnRef:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().PNREF.toString()))
    End Method
    

    Method getRespMsg:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().RESPMSG.toString()))
    End Method
    

    Method getResult:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().RESULT.toString()))
    End Method
    

    Method getScore:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().SCORE.toString()))
    End Method
    

    Method getStatus:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().STATUS.toString()))
    End Method
    

    Method getFraudCode:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().FRAUDCODE.toString()))
    End Method
    

    Method getFraudMsg:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().FRAUDMSG.toString()))
    End Method
    

    Method getOrigResult:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().ORIGRESULT.toString()))
    End Method
    

    Method getAvsAddr:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().AVSADDR.toString()))
    End Method
    

    Method getAvsZip:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().AVSZIP.toString()))
    End Method
    

    Method getErrCode:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().ERRCODE.toString()))
    End Method
    

    Method getException1:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION1.toString()))
    End Method
    

    Method getException2:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION2.toString()))
    End Method
    

    Method getException3:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION3.toString()))
    End Method
    

    Method getException4:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION4.toString()))
    End Method
    

    Method getException5:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION5.toString()))
    End Method
    

    Method getException6:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION6.toString()))
    End Method
    

    Method getException7:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().EXCEPTION7.toString()))
    End Method
    

    Method getReason1:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().REASON1.toString()))
    End Method
    

    Method getReason2:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().REASON2.toString()))
    End Method
    

    Method getReason3:String()
        Return String(Self.keyValuePairs_TransactionResult.get(PaymentTransactionKeysFactory_S.getInstance().REASON3.toString()))
    End Method
End Type

Type TransactionResult_S
    Global jinst:TransactionResult_S

    Function jc:TransactionResult_S()
        If jinst = Null Then
            jinst = New TransactionResult_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

