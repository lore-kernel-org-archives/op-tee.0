Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7761B606A31A
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 10:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4QZtMKw
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BF8EB45516
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 10:04:19 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4QZtMKw;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1AE9744ED2
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 10:04:15 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhWg2695726
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 10:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=; b=ZojWQfmKQ1A4X4jf
	cbztiwJyy5j+b3IIvc07f8gdKvb4GN9DhUfi7StJirh+VcIR+8DWXMTTm5XvkK44
	gWqMQ5a+wGfv45SR1K4UuPhrsTUw2+60ePeSbx39fFQQ1H6zbrIQjIsTSCYYRvEE
	Z8JQewPxxZgvcsSmSI6rp4gy0jpc5ar8ukllO0dtIoW7L6iy46PDMYj7RM3pznhi
	jfQQt0s3jXe611EhJjKInPhZidR8MEJsZUxcSuMkzpUc+O3s4JS/JsrObRgqdGkl
	KPpVuT5QOlAvngimjFLgTj9097J26LrOGwx7Y1SGr1HfLVRZLsKtmg7EWm+pUueo
	NcDn6w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrqad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce43b670e74so74287a12.0
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847445; x=1798452245; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=W4QZtMKwofdsPaZXGDL3pnevMkIVQM+sY4k2gc4m8ORL3aSStDmbgRsYLJ/5FNJYoO
         /0ApD/bO7TCH4oeSc6iCirUpI2N4powkhv0Ts6kpKJLYB6CPCSbdrb8cAVSMBBkDEL4q
         vVPP9pcnu6EmUo/Ax47HLVC8ZF1/JIA+uibjWpY2SW44w9fCn2lJCUl/KmXnn4a/svgW
         2zKke62m43I3U+fD7u1KsmaadYkbOe757uRKprWLMHIsX2S9KV91TkvzzaOsPUbgisCW
         k6kLRXM4kFkzQTmhvCOa1QrskMQjEHgvbhb1b1QRMx7uqwj7/HnC8n3ZFTepOfqBu2jn
         VE9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847445; x=1798452245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=Mrr08lmw+/7xxSjUqTqlc3GspqFOECB5LHllnYcqxgfIPXWmHtBU+eCxQULlrb0qyI
         wrj/AU0lQ4/2l+lXomhWjTFUqIAV0e5bdrmg/HskjfNXG9+hZMKPQYzm8FxFxLMvGMg4
         RNUXw8TzOy7m3myCP7+yYByIKogbQgsk2o1ZVkXhid0iH6/56ZvOkvXyBtZJ5kb9jQoi
         xRAQNinfZmvwHkYI1admH3VS862+XgyAm/DmZZVT0Qm1/VfKy+weU3M7kZ+p4+pP1pti
         D5o/FUUmxXqCR5RzRwEZ40VQFJ9tYVgKeOUoa1J08WwLkcW6IqDXNL7gV5+yBLLCcxFs
         VcCw==
X-Forwarded-Encrypted: i=1; AL+hErHCiPVl//w8HyTwSOW53ZTsIsGcuHHIGljNUgdc4Frq48AwENIWIo+YMO3ZV+NyXESELWICyxo=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uHOR197ELUx++pbgqDhp/KNTzCb5Ms2ZmxE6nIuKJg26TLwskMM
	LjuLCTS27XJ0w9C6ThYOkmbjRrWA3x4Kwxxb7loCqmf63QlnhBYJKEtWj2gqCs1XPK5UEx9e8S7
	WJlIQ0xA72BzKPqgdZsoHRo85a9cybKf1aVh08Vi530qz2dKBDjuqPRZBL/OQaJE7nWYLBGXA
X-Gm-Gg: AZFdTZcF0pyJPDbffjCM4GoasQgMb7z10Y4SyT+Sc2N0hUB06Hv6Fv6mRv3oyGZnrGp
	KrWpY4RHYxPFXvv8fXc+RVU86cyShFanpWeVyYU7PdmhfTvH0B8BR0ijTTM8qiaHJ6Yo4NMBHBO
	DzkspYKNphf4buWgcPQRug2JpKIQWN2HISlK0N/M7tZNYVL/WIFIxFKjAOAy32QXibObU7vmtUH
	o15oIaC7kNFpnwq9KZ/gC9BQrZJRG9uwl2P7BdSwVELP+FeY+nrWfZ/zRGGvpvwGfjthTNM27M8
	mYGVLU46a3kPN3qmK4cNgYlcp8hqyFu5Ti2Gznz33ks+gs3n/wXc4zeSJ3fPgYrkb6fnYv44R7+
	ppj7KOmLt0Do5J2CBh9LrJPC2f1RLbtetr6w7tDqUPPwIlP7/3aU5HzNthe1ZID99Nr/O7ko3re
	Tc10GjZp/o6lIbgUI=
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298093637.30.1797847444950;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298071637.30.1797847444493;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm5472445a12.6.2026.12.21.02.04.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Message-ID: <bceb70fe-5ac8-4838-b493-5ac74e50b60e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:33:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] tpm: Introduce Qualcomm TPM driver
To: Sumit Garg <sumit.garg@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-2-3d9321ace107@oss.qualcomm.com>
 <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XnuwLL5IB7-NUu-wMv0KwQERobpgSs5t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1YzjeUQd7+DA
 Ih882bLd/29E6k92VpmZDFxycCwcSBQP6TnMxI3E17VFHxi+mJj3jZblWTHBtkimlGeqKFYW5Lb
 oorv41YoB4grJh8Hbwil7j46goM34VU=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f995 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=siBYS7QW6h_FrHcN3m8A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: XnuwLL5IB7-NUu-wMv0KwQERobpgSs5t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzGyBZnsadEAV
 EzURyCWynt9WECg0lJxDtJpL76Qwa9Xf15BIZJWKSq0sJBA/q+QyXZil2mOpbIP8Ty8NvRHZGOf
 /hgRVu4Z5K6oyzU2q6FXbXpanFuApag7iYmLp06sWLDNCm9pdNYVNCtuY8bJMh+eu4+uLQvO1yD
 U9ZRRZvNOeZ4BLrFmIE0WzH1NHdT0+vYLzKZUnUqOSI7XczOWdWSLsokJThJLm6ZfJet4FkiZmL
 OAduLMfzdNuOhCvL46cX9WU29vWZ331FtcZopg6BectPSeHqFJFxWCjgyZHiTefuFzScvmL5o4v
 oe5NipN+hvw46KxSnok3NEjuzAbsCv28T1nbPkrKLxkwyGSJ5xxsUp0y0VBm38zOuQOl/kfX4bp
 LzltZ+LBk/i+l0yiww0RTu8LOEuyypFcazfwc27zLGwCe4Lfw3gY3eFsh3g55YHK8gERB/UtbOw
 zNNDM+V3vXsAJ2R9hag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.98%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	NEURAL_HAM(-0.00)[-0.995];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.215.197:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca,vger.kernel.org,lists.trustedfirmware.org];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1AE9744ED2
X-Spamd-Bar: ------
Message-ID-Hash: TKYJJGN4SC7MF5NUWZDFXX6YFR7WH6CU
X-Message-ID-Hash: TKYJJGN4SC7MF5NUWZDFXX6YFR7WH6CU
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/TKYJJGN4SC7MF5NUWZDFXX6YFR7WH6CU/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> +static int tpm_qcom_cmd_ready(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_START);
> 
> As per your reply to Amir on v2, TRANSFER_START is only an optimization hint
> for the dTPM SPI transfer. Do we really want to fail every TPM command if
> it fails? tpm_try_transmit() aborts the command on a cmd_ready() error,
> while the go_idle() return value is ignored anyway.

Yes, it's an optimization command and I wanted to understand why the
optimization fails so kept return value in recent revision.
To make overall feature work without optimzation, will drop return val.
For go_idle, even after returning value still TPM layer won't honor so
it's no-op.

>> +}
>> +
>> +static int tpm_qcom_go_idle(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_END);
>> +}
>> +
>> +/*
>> + * The raw TPM2 command in @buf is sent directly as send_command's UBUF-in
>> + * param and the raw TPM2 response is read back from its UBUF-out param.
>> + */
>> +static int tpm_qcom_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
>> +			 size_t cmd_len)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +	struct tpm_header *header = (struct tpm_header *)buf;
>> +	size_t resp_len = min_t(size_t, bufsiz, TPM_QCOM_REQ_RSP_SIZE);
>> +	int ret;
>> +
>> +	if (cmd_len > TPM_QCOM_REQ_RSP_SIZE)
>> +		return -EIO;
>> +
>> +	u8 *response __free(kfree) = kzalloc(resp_len, GFP_KERNEL);
> 
> This bounce buffer isn't needed. qcomtee copies the input UBUF into its message
> before the invocation and copies the output UBUF back only after it
> completes, so you can rather pass @buf directly for both:
> 
> 	ret = tpm_qcom_send_command(pvt_data, buf, cmd_len, buf, &resp_len);
> 
> and drop the kzalloc() and memcpy() below.
Sure.

-- 
Regards
Kuldeep

