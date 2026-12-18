Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CFC606A337
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=XKUQflkt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn3j2zBg
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 59B9B50382
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588486;
	bh=22qvUdt9ZFYsnG3xL1/D0JUSiI5WSScb7vl/iRPQIUU=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=XKUQflktzYeQ5BEKfEGGAye7IFyESDIUqryNWlJvRoRJztfH98+53bpn/rRrtS/nO
	 eOk5rretIjlM3WzorSUrofVi9dpbhscZvzWO/KPDpeFVAzMPl+pVb2Rs/e2vQSJwjY
	 R39nVJydt4HYFjvtdBp9RBDDRgJD/RZAzclirXRXC5Jb2CWotM7wiEMpgYVzlP2dTS
	 D0wW1AAaoa6XJ6AIUut2jnPKPyn+4QluSYBAZE4SIrLyFJgl/raOUVs/a+Lyx5Ln6k
	 CHSqThkEN1QajM2VstKQWwI9nRU+fQkxqYP+dDT1Rr6SFjesmLv8fogDtECtO738qn
	 x9JBxDh+memYw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id F28DD4388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:01 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn3j2zBg;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 910EC6129A;
	Fri, 18 Dec 2026 10:08:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C830E1F000D9;
	Fri, 18 Dec 2026 10:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588481;
	bh=EdjkLj3ZfsWRKbJ4ZacGL/Fx0LRjstqSopiy1zh12DM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yn3j2zBg14/1qqz+y8vkFOrlkSWVstc/sTrRxHIqBtnS3vf/mlhKW25IzZgrBfiLf
	 6DTh0HpQbusGNEHWKqWeK/zzpRiRtSIA7NPVQ591AbcleFRyg2KCIEpfjPVaOHeV7n
	 vKG11pHq5xNcL2yYkGNgIOua2JvWyFLK22UU7HSvCKptOCkhSKNeKM4WSllch2VLER
	 up+oGFb68lKSI/7/CF0O11QTj4XeKFNq5AS+AsdSvo/pxeSueRvIiXMKnxJpyYIGBE
	 m72u3emGpR2k0HHy5YW9sYIXCzrDmY2khomtbBbgApOhz/YPUFwoN9oUhHJHBy4bUL
	 qbO3pBSOsqWQQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/10] tee: qcomtee: Validate all parameters for
 TEE_OBJREF_NULL credentials
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-2-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-2-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846734.13118.8308294436420697910.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=874; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=22qvUdt9ZFYsnG3xL1/D0JUSiI5WSScb7vl/iRPQIUU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWb/3Lg6wSDp5SWrLohttTuurWr742ex9WHnYjIPHM
 cJHS1O/o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZyUIDhvytjX+Pe9udZTLsc
 WO7avfofuL/lycUo30k/9L4u7OM4t4/hn5LY7Ew16z02X+Ym1x0PPJXSMSN+fcEc9u9hOb/nbzp
 TxwkA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.29 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.69)[98.63%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: F28DD4388E
X-Spamd-Bar: -------
Message-ID-Hash: CW2OQUGFYUUTO5OFSO7M6S75AAZRII3P
X-Message-ID-Hash: CW2OQUGFYUUTO5OFSO7M6S75AAZRII3P
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/CW2OQUGFYUUTO5OFSO7M6S75AAZRII3P/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
> QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
> and output object references appear in params[0] and params[1]
> respectively.  Because qcomtee_prepare_msg() groups parameters by type
> regardless of slot order, user space can bypass the check by reordering
> the parameters or appending an extra parameter and register as a
> privileged QTEE client.
> 
> Scan all num_params entries and reject any input object reference with
> id == TEE_OBJREF_NULL.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
