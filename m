Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1C6606A33B
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 13:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=2IoVsXi3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZfK0KpsZ
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BD93750384
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 13:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797601189;
	bh=D9uK27WCY/t9CNGyGia1OJoQxTmoPk7MngFjceWof7Q=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=2IoVsXi3HLj3sE+Kh+VczGOWXsxKbOhsULwIhaQHoUrw3AmMGg4Ki4mI1L9YdPql7
	 2o+NEBr/tbC3grfYHzus6Qs31adaMTKPzw8MysFBYobQX7EVGF0RFSv/27celX+A4p
	 /3Zfc9VW0Iuf3n2r+FYSayU/DV3UMx63lUZQCaT5rL+hmmfIopfDFGB6WREDlt+mxJ
	 7tlMSrphWYlZizBcFj3PfnWc0rhKpYg6PR0ciEKpPnI2wrfYLiXKZ+RzJJwVo7IOde
	 T4UYiJk/zkd/uF7Rft+tLE1QWCdhFC7j6B82KElvqHQ/Sk0AUsy61RA/RLgdD2JNVw
	 HA/Xevo8jmpRw==
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5216844EF9
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 11:50:23 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZfK0KpsZ;
	dkim-atps=neutral
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797594619; bh=D9uK27WCY/t9CNGyGia1OJoQxTmoPk7MngFjceWof7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZfK0KpsZYbFYnDS5n7VA8qS5BBUdHPanmhYUJipl2pxge3+l5TlpOKNQgr45cwkOd
	 bo1xXqIqWGUrxJhFonJCr+7zgN1R5LCZrg3sJJyv2wNTj/oGYkwOH0A/26m9l4qeca
	 4SjRw461Bn/ctRpDZ+OeJNxxYH53mRfP1awfbvQo=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id C8C29418; Fri, 18 Dec 2026 19:50:12 +0800
X-QQ-mid: xmsmtpt1797594612tfwb7h188
Message-ID: <tencent_52C233A145B5549DFEBBEFE82E544808950A@qq.com>
X-QQ-XMAILINFO: NmRjDopJZVxOV6nqifMYY9p5ZF0osgzyDbvAK4YGRg05r7dWe4eKzb1WImtiQx
	 hRkV7sEoDhFAqMOvCwAZhJyGdsYWpADRxCZKJSp+IGf/0o8xBcAVQRjU0hv/JA8+JB/6q2S1ZbFG
	 RkFyiEiOXQT7EqSsNmCWknIqr2bGw9uziY2zrv986t/AyDcI8p0nrDcQb9kvPEtVbYZzLgrF2e9c
	 FCyowdsuj1zISY2b8gV+dalQ2ss9HC8bdy9viMERKRWYoUtwKMtzz702UuOLyJGNBWAq1A75NAGw
	 tvqFrnCzWWigMyVLqSr1wwqNQRRWLdMqUcWuN4dYRz4T7zXjjoracjbO7k/foVPzm9AK4d5wzFDo
	 eY31SNG+EInq9y5Ar0M7B9Ohd5JsJmyQ4AoOk6tzzaGO7ma8aYpqwNTx4tCrPDXwP0XygVhq330d
	 VIzjUhu7YSQZABqxp6+Ig3lYLcd8zsVXshGzdV9uTgfvleT232c4qqKaJRbtK8ocREYrSM5xSIhh
	 78YTTTfps5RFAIFfBKJlKyTi8C8eh/NlQPBvxh+RBA1PXJLTboty4ikf5DVBp/tkfewYpB4LjZgP
	 bj2D3CDnjosWdHbyVxpvn9YHcnrTmJStwhFrjy01GiQowSOWhqHkkWh8HFNg1GvsCxYAKOcpB9hf
	 BgjBJ5YdkwufCLEDf5NY4Jv3DidGLTguPBCKx2D0nvcRsyYeGQBXWZIFw0FkTT36ATwnSfRUgava
	 l+pYResZVNQWZOrdnYCM2ZM+CiEXUZBkG85rmmVUUWtL9FW+On4j1eI22fo1Wg86KeegFXjVAIPJ
	 DkzYRyEkpBHpLCrWW+k+nQVT5tXorN4XmdEZ6H73xFscCy+XLry73Qbyl/lLbeTJkQIhwg3NZcWB
	 vjrJCqpUz9N4OhogocReztX5IS0dyXh9YkM1FPSgbxV0msOijg4h/ZTS6k4+vWZK7EyuRyTtd2aF
	 7+DUVGff1zP3MUAalRGrv9zC6UxF4r/KM1api66TAmf6c/b3ycmXfIzz6u02p0X5FsY9jR5K3cAE
	 elELCORObx2BMoT5PXGC7y7uTRZG8=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
To: Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH 1/2] tee: avoid phys_addr_t truncation in static protected memory pool
Date: Fri, 18 Dec 2026 19:50:11 +0800
X-OQ-MSGID: <20261218115011.1129-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-2-1045704958@qq.com>
References: <20261206113813.9768-2-1045704958@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.60 / 15.00];
	BAYES_HAM(-2.90)[99.59%];
	DMARC_POLICY_ALLOW(-0.50)[qq.com,quarantine];
	R_MISSING_CHARSET(0.50)[];
	RWL_MAILSPIKE_VERYGOOD(-0.20)[162.62.57.87:from];
	R_SPF_ALLOW(-0.20)[+ip4:162.62.57.0/24];
	R_DKIM_ALLOW(-0.20)[qq.com:s=s201512];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:132203, ipnet:162.62.56.0/22, country:CN];
	RCVD_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_FROM(0.00)[qq.com];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[162.62.57.87:from];
	FREEMAIL_ENVFROM(0.00)[qq.com];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DWL_DNSWL_NONE(0.00)[qq.com:dkim];
	DKIM_TRACE(0.00)[qq.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5216844EF9
X-Spamd-Bar: ---
X-MailFrom: 1045704958@qq.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 2WQQSOQ3DEYFQQP6CBJDBDZAWLQCJ6IP
X-Message-ID-Hash: 2WQQSOQ3DEYFQQP6CBJDBDZAWLQCJ6IP
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:39:46 +0000
CC: Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/2WQQSOQ3DEYFQQP6CBJDBDZAWLQCJ6IP/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jingyi Sun via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jingyi Sun <1045704958@qq.com>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit,

Thank you for the review!

You are completely right: static_protmem_pool_init() is the only in-tree
caller of tee_protmem_static_pool_alloc(), and res.result.start is an
unsigned long coming from a 32-bit SMC register, so no current in-tree
32-bit caller can pass a pool address >= 4 GiB. And yes, our QEMU test
called tee_protmem_static_pool_alloc() directly with a >= 4 GiB address
to exercise the API.

The reason I included patch 1/2 is that tee_protmem_static_pool_alloc()
is an EXPORT_SYMBOL_GPL API that takes a phys_addr_t (validating it with
pfn_valid(PHYS_PFN(paddr)) and storing it in stp->pa_base), yet passes it
directly to gen_pool_add(), which truncates to unsigned long -- unlike
tee_shm_pool_alloc_res_mem() in tee_shm_pool.c which uses
gen_pool_add_virt().

Since no current in-tree caller can trigger this on 32-bit, this
definitely does not warrant Cc: stable. Would you prefer keeping it
without Cc: stable as a defensive API fix for phys_addr_t consistency,
or dropping patch 1/2 altogether?

Best regards,
Jingyi

