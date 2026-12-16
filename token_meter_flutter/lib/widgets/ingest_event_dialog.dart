// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Modal dialog for logging live telemetry events or testing waste rules.
class IngestEventDialog extends StatefulWidget {
  final List<Project> projects;
  final int? initialProjectId;
  final Future<void> Function(IngestUsageRequest request) onSubmit;

  const IngestEventDialog({
    super.key,
    required this.projects,
    required this.initialProjectId,
    required this.onSubmit,
  });

  @override
  State<IngestEventDialog> createState() => _IngestEventDialogState();
}

class _IngestEventDialogState extends State<IngestEventDialog> {
  late int _projectId;
  String _provider = 'google';
  String _model = 'gemini-2.5-flash';
  String _sourceTool = 'vscode';
  final _inputCtrl = TextEditingController(text: '1600');
  final _outputCtrl = TextEditingController(text: '540');
  final _contextCtrl = TextEditingController(text: '1200');
  final _hashCtrl = TextEditingController(text: 'sys_core_v1');
  final _previewCtrl = TextEditingController(
    text: 'Implement endpoint handler',
  );
  bool _submitting = false;

  static const Map<String, List<String>> _modelsByProvider = {
    'google': ['gemini-2.5-flash', 'gemini-2.5-pro', 'gemini-2.0-flash'],
    'openai': ['gpt-4o-mini', 'gpt-4o', 'o3-mini'],
    'anthropic': ['claude-3-5-haiku', 'claude-sonnet-4', 'claude-opus-4'],
  };

  @override
  void initState() {
    super.initState();
    _projectId =
        widget.initialProjectId ??
        (widget.projects.isNotEmpty ? widget.projects.first.id! : 1);
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _outputCtrl.dispose();
    _contextCtrl.dispose();
    _hashCtrl.dispose();
    _previewCtrl.dispose();
    super.dispose();
  }

  void _applyPreset(String preset) {
    setState(() {
      if (preset == 'efficient') {
        _provider = 'google';
        _model = 'gemini-2.5-flash';
        _sourceTool = 'vscode';
        _inputCtrl.text = '1400';
        _outputCtrl.text = '620';
        _contextCtrl.text = '900';
        _hashCtrl.text = 'clean_ctx_v2';
        _previewCtrl.text = 'Targeted unit test generation';
      } else if (preset == 'repeated') {
        _provider = 'openai';
        _model = 'gpt-4o';
        _sourceTool = 'cursor';
        _inputCtrl.text = '1100';
        _outputCtrl.text = '160';
        _contextCtrl.text = '9600';
        _hashCtrl.text = 'rag_prompt_v2';
        _previewCtrl.text = 'Repeated full-repo context prompt';
      } else if (preset == 'spike') {
        _provider = 'anthropic';
        _model = 'claude-sonnet-4';
        _sourceTool = 'claude_code';
        _inputCtrl.text = '9500';
        _outputCtrl.text = '1800';
        _contextCtrl.text = '28000';
        _hashCtrl.text = 'agent_loop_v3';
        _previewCtrl.text = 'Unfiltered build logs pasted into context';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final models = _modelsByProvider[_provider] ?? ['gemini-2.5-flash'];
    if (!models.contains(_model)) {
      _model = models.first;
    }

    return AlertDialog(
      title: const Text('Log AI Usage Event'),
      content: SizedBox(
        width: 470,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quick presets to test waste detection:',
                style: TextStyle(
                  fontSize: 12,
                  color: TokenMeterTheme.textMuted,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Efficient Flash Call'),
                    onPressed: () => _applyPreset('efficient'),
                  ),
                  ActionChip(
                    label: const Text('Repeated Context Loop'),
                    onPressed: () => _applyPreset('repeated'),
                  ),
                  ActionChip(
                    label: const Text('Oversized Spike'),
                    onPressed: () => _applyPreset('spike'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                initialValue: _projectId,
                decoration: const InputDecoration(labelText: 'Project'),
                items: widget.projects
                    .map(
                      (p) => DropdownMenuItem(
                        value: p.id!,
                        child: Text(p.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _projectId = v);
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _provider,
                      decoration: const InputDecoration(labelText: 'Provider'),
                      items: const [
                        DropdownMenuItem(
                          value: 'google',
                          child: Text('Google'),
                        ),
                        DropdownMenuItem(
                          value: 'openai',
                          child: Text('OpenAI'),
                        ),
                        DropdownMenuItem(
                          value: 'anthropic',
                          child: Text('Anthropic'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) {
                          setState(() {
                            _provider = v;
                            _model = _modelsByProvider[v]!.first;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _model,
                      decoration: const InputDecoration(labelText: 'Model'),
                      items: models
                          .map(
                            (m) => DropdownMenuItem(value: m, child: Text(m)),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _model = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Input Tokens',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _outputCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Output Tokens',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _contextCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Context Tokens',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _sourceTool,
                      decoration: const InputDecoration(
                        labelText: 'Source Tool',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'vscode',
                          child: Text('VS Code'),
                        ),
                        DropdownMenuItem(
                          value: 'cursor',
                          child: Text('Cursor'),
                        ),
                        DropdownMenuItem(
                          value: 'claude_code',
                          child: Text('Claude Code'),
                        ),
                        DropdownMenuItem(
                          value: 'antigravity',
                          child: Text('Antigravity'),
                        ),
                        DropdownMenuItem(value: 'api', child: Text('API')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _sourceTool = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _hashCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Prompt / Context Hash',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _previewCtrl,
                decoration: const InputDecoration(
                  labelText: 'Task / Prompt Summary',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting
              ? null
              : () async {
                  setState(() => _submitting = true);
                  final req = IngestUsageRequest(
                    projectId: _projectId,
                    provider: _provider,
                    model: _model,
                    sourceTool: _sourceTool,
                    inputTokens: int.tryParse(_inputCtrl.text.trim()) ?? 0,
                    outputTokens: int.tryParse(_outputCtrl.text.trim()) ?? 0,
                    contextTokens: int.tryParse(_contextCtrl.text.trim()) ?? 0,
                    promptHash: _hashCtrl.text.trim().isEmpty
                        ? null
                        : _hashCtrl.text.trim(),
                    promptPreview: _previewCtrl.text.trim().isEmpty
                        ? null
                        : _previewCtrl.text.trim(),
                  );
                  await widget.onSubmit(req);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
          child: Text(_submitting ? 'Logging...' : 'Ingest Event'),
        ),
      ],
    );
  }
}
